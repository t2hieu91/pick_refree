import '../../scoring/scoring_engine.dart';

/// Values come from the application clock adapter, never from the pure engine.
/// Monotonic values can only be compared inside the same proven clock domain.
final class RecoveryClockReading {
  const RecoveryClockReading(this.wallUtc, this.monotonicMicros, this.domain);
  final DateTime wallUtc;
  final int monotonicMicros;
  final String domain;
}

final class RecoveryTimerOrigin {
  const RecoveryTimerOrigin(this.eventId, this.reading);
  final String eventId;
  final RecoveryClockReading reading;
}

/// Presentation-only timer recovery; observing never changes state or queue.
/// T30 must wire the actual device clock and referee confirmation controls.
final class RecoveryTimerClock {
  RecoveryTimerClock(
    this.state, {
    required this.allowedClockDrift,
    this.origin,
  }) {
    if (allowedClockDrift.isNegative ||
        allowedClockDrift.inMicroseconds > 9007199254740991) {
      throw ArgumentError('Clock drift must be a bounded nonnegative duration');
    }
  }

  final EngineState state;
  final Duration allowedClockDrift;
  final RecoveryTimerOrigin? origin;
  RecoveryClockReading? _previous;
  bool _anomaly = false;

  JsonMap observe(RecoveryClockReading current) {
    final timer = state.toJson()['timer'];
    if (timer == null) {
      return {
        'clock_status': 'NOT_NEEDED',
        'remaining_seconds': null,
        'warning': false,
        'requires_confirmation': false,
        'auto_resume': false,
      };
    }
    if (!current.wallUtc.isUtc ||
        current.wallUtc.year < 1 ||
        current.wallUtc.year > 9999 ||
        current.monotonicMicros < 0 ||
        current.monotonicMicros > 9007199254740991 ||
        current.domain.isEmpty) {
      throw ArgumentError('An explicit UTC/monotonic clock domain is required');
    }
    final saved = Map<String, Object?>.from(timer as Map);
    final started = DateTime.parse(saved['started_at'] as String).toUtc();
    final previous = _previous;
    if (previous != null) {
      if (current.domain != previous.domain ||
          current.monotonicMicros < previous.monotonicMicros ||
          current.wallUtc.isBefore(previous.wallUtc) ||
          (current.wallUtc.difference(previous.wallUtc).inMicroseconds -
                      (current.monotonicMicros - previous.monotonicMicros))
                  .abs() >
              allowedClockDrift.inMicroseconds) {
        _anomaly = true;
      }
    }
    _previous = current;
    if (current.wallUtc.isBefore(started)) _anomaly = true;
    final initial = origin;
    var verified = false;
    var elapsed = 0;
    if (initial != null) {
      final reading = initial.reading;
      if (initial.eventId != saved['start_event_id'] ||
          !reading.wallUtc.isUtc ||
          reading.wallUtc != started ||
          reading.monotonicMicros < 0 ||
          reading.monotonicMicros > 9007199254740991 ||
          current.domain != reading.domain ||
          current.monotonicMicros < reading.monotonicMicros) {
        _anomaly = true;
      } else {
        elapsed = current.monotonicMicros - reading.monotonicMicros;
        if ((current.wallUtc.difference(reading.wallUtc).inMicroseconds -
                    elapsed)
                .abs() >
            allowedClockDrift.inMicroseconds) {
          _anomaly = true;
        } else {
          verified = true;
        }
      }
    }
    int? remaining;
    bool? warning;
    if (!_anomaly && verified) {
      final duration = saved['duration_seconds'] as int?;
      if (duration != null) {
        final raw = (duration * 1000000 - elapsed + 999999) ~/ 1000000;
        remaining = raw < 0 ? 0 : raw;
        warning = remaining <= 15;
      } else {
        warning = false;
      }
    }
    return {
      'clock_status': _anomaly
          ? 'CLOCK_ANOMALY'
          : verified
          ? 'MONOTONIC_VERIFIED'
          : 'UNVERIFIED_RESTART',
      'remaining_seconds': remaining,
      'warning': warning,
      'requires_confirmation': true,
      'auto_resume': false,
      'timer': saved,
    };
  }
}
