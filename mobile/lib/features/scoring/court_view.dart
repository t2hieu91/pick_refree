import 'package:flutter/material.dart';

import '../../application/mobile_session.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../scoring/scoring_engine.dart';

class CourtView extends StatelessWidget {
  const CourtView({
    super.key,
    required this.state,
    required this.presentation,
    required this.flipped,
  });
  final JsonMap state, presentation;
  final bool flipped;

  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context),
        e = object(state['execution']),
        positions = object(state['positions']);
    final names = <String, String>{};
    for (final group in ['players_a', 'players_b']) {
      for (final player in presentation[group] as List) {
        final p = object(player);
        names[p['id'] as String] =
            (p['short_name'] ?? p['display_name']) as String;
      }
    }
    final aLeft = (e['team_a_end'] == 'END_A') != flipped;
    final left = aLeft ? 'a' : 'b', right = aLeft ? 'b' : 'a';
    String id(String team, bool top) =>
        positions['team_${team}_${top ? 'left' : 'right'}'] as String;
    final playerIds = [
      id(left, true),
      id(left, false),
      id(right, false),
      id(right, true),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final centers = [
          Offset(box.maxWidth * .24, box.maxHeight * .27),
          Offset(box.maxWidth * .24, box.maxHeight * .75),
          Offset(box.maxWidth * .76, box.maxHeight * .27),
          Offset(box.maxWidth * .76, box.maxHeight * .75),
        ];
        final server = playerIds.indexOf(
              e['server_player_id'] as String? ?? '',
            ),
            receiver = playerIds.indexOf(
              e['receiver_player_id'] as String? ?? '',
            );
        Widget cell(int i, bool ownRight) {
          final serving = i == server, receiving = i == receiver;
          final color = serving
              ? Colors.green
              : receiving
              ? Colors.amber
              : Theme.of(context).colorScheme.outline;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(
                    alpha: (serving || receiving) ? 0.23 : 0.06,
                  ),
                  border: Border.all(
                    color: color,
                    width: serving || receiving ? 2 : 1,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      serving
                          ? Icons.sports_tennis
                          : receiving
                          ? Icons.gps_fixed
                          : Icons.person_outline,
                      size: 22,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            names[playerIds[i]] ?? playerIds[i],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 18,
                              height: 1.1,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '${ownRight ? s.prepRight : s.prepLeft}${serving
                                ? ' · ${s.prepServerPlayer}'
                                : receiving
                                ? ' · ${s.prepReceiverPlayer}'
                                : ''}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, height: 1.1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        Widget half(bool onLeft) {
          final a = onLeft ? aLeft : !aLeft;
          final end = a
              ? e['team_a_end']
              : (e['team_a_end'] == 'END_A' ? 'END_B' : 'END_A');
          return Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                  child: Text(
                    '${a ? s.prepTeamA : s.prepTeamB} · $end',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                cell(onLeft ? 0 : 2, !onLeft),
                cell(onLeft ? 1 : 3, onLeft),
              ],
            ),
          );
        }

        return Semantics(
          label: s.courtLegalPositions,
          child: CustomPaint(
            foregroundPainter: _CourtLines(
              server < 0 ? null : centers[server],
              receiver < 0 ? null : centers[receiver],
            ),
            child: Row(
              children: [half(true), const SizedBox(width: 30), half(false)],
            ),
          ),
        );
      },
    );
  }
}

class _CourtLines extends CustomPainter {
  const _CourtLines(this.server, this.receiver);
  final Offset? server, receiver;
  @override
  void paint(Canvas canvas, Size size) {
    final net = Paint()
      ..color = Colors.blueGrey
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(size.width / 2, 4),
      Offset(size.width / 2, size.height - 4),
      net,
    );
    final a = server, b = receiver;
    if (a == null || b == null) return;
    final start = Offset(
      size.width / 2 + (a.dx < size.width / 2 ? -14 : 14),
      a.dy,
    );
    final end = Offset(
      size.width / 2 + (b.dx < size.width / 2 ? -14 : 14),
      b.dy,
    );
    final delta = end - start, unit = delta / delta.distance;
    final arrow = Paint()
      ..color = Colors.blue.shade700
      ..strokeWidth = 3;
    canvas.drawLine(start, end, arrow);
    final normal = Offset(-unit.dy, unit.dx);
    canvas.drawLine(end, end - unit * 12 + normal * 7, arrow);
    canvas.drawLine(end, end - unit * 12 - normal * 7, arrow);
  }

  @override
  bool shouldRepaint(_CourtLines old) =>
      old.server != server || old.receiver != receiver;
}
