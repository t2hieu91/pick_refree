import 'dart:async';

import 'package:flutter/material.dart';

import '../../application/match_controller.dart';
import '../../l10n/generated/app_localizations.dart';

/// Timer observation never writes an event. Each resume/end swap is an explicit
/// referee command, with durable write feedback owned by the match controller.
class MatchControls extends StatelessWidget {
  const MatchControls({super.key, required this.controller});
  final MatchController controller;

  Future<bool> confirm(BuildContext context, String message) async {
    final s = AppLocalizations.of(context);
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(s.prepCancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(s.prepConfirm),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> pause(BuildContext context) async {
    final s = AppLocalizations.of(context), reason = TextEditingController();
    final value = await showDialog<String>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          scrollable: true,
          title: Text(s.controlPause),
          content: TextField(
            controller: reason,
            autofocus: true,
            maxLength: 1000,
            decoration: InputDecoration(labelText: s.controlReason),
            onChanged: (_) => setDialogState(() {}),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(s.prepCancel),
            ),
            FilledButton(
              onPressed: reason.text.trim().length < 3
                  ? null
                  : () => Navigator.pop(context, reason.text.trim()),
              child: Text(s.prepConfirm),
            ),
          ],
        ),
      ),
    );
    if (value != null) await controller.pause(value);
    // Lock/commit immediately on confirmation. Dispose the input only after
    // its exit animation,without leaving an editable scoring window first.
    await Future<void>.delayed(const Duration(milliseconds: 250));
    reason.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppLocalizations.of(context), e = controller.execution;
    final interruption = e['interruption'];
    final timer = controller.timerView,
        remaining = timer['remaining_seconds'] as int?;
    final warning = timer['warning'] == true;
    final unknown =
        timer.isNotEmpty && timer['clock_status'] != 'MONOTONIC_VERIFIED';
    String timerText() {
      if (unknown) return s.controlClockUnknown;
      if (interruption == 'PAUSED') return s.controlPauseNoQuota;
      if (remaining == null) return '';
      final time =
          '${(remaining ~/ 60).toString().padLeft(2, '0')}:${(remaining % 60).toString().padLeft(2, '0')}';
      return remaining == 0
          ? '$time · ${s.controlExpired}'
          : warning
          ? '$time · ${s.controlLast15}'
          : time;
    }

    Widget button(String label, VoidCallback? action) => Padding(
      padding: const EdgeInsets.only(right: 6),
      child: OutlinedButton(onPressed: action, child: Text(label)),
    );
    if (e['lifecycle'] == 'FINISHED')
      return SizedBox(
        height: 40,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            s.controlSingleGameDone,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    final quota = controller.engine.context.timeoutQuota;
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          if (interruption == 'NONE') ...[
            button(
              '${s.controlTimeoutA} (${quota - (e['timeouts_used_a'] as int)})',
              controller.canRally && (e['timeouts_used_a'] as int) < quota
                  ? () => unawaited(() async {
                      if (await confirm(context, s.controlTimeoutConfirmA))
                        await controller.timeout(
                          controller.engine.context.teamAId,
                        );
                    }())
                  : null,
            ),
            button(
              '${s.controlTimeoutB} (${quota - (e['timeouts_used_b'] as int)})',
              controller.canRally && (e['timeouts_used_b'] as int) < quota
                  ? () => unawaited(() async {
                      if (await confirm(context, s.controlTimeoutConfirmB))
                        await controller.timeout(
                          controller.engine.context.teamBId,
                        );
                    }())
                  : null,
            ),
            button(
              s.controlPause,
              controller.canRally ? () => unawaited(pause(context)) : null,
            ),
            Expanded(
              child: Text(
                s.controlQuotaNote,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ] else ...[
            if (interruption == 'TIMEOUT' || interruption == 'PAUSED')
              button(
                s.controlResume,
                controller.canAct
                    ? () => unawaited(() async {
                        if (await confirm(context, s.controlResumeConfirm))
                          await controller.resume();
                      }())
                    : null,
              ),
            if (interruption == 'CHANGE_ENDS_PENDING')
              button(
                s.controlConfirmEnds,
                controller.canAct
                    ? () => unawaited(() async {
                        if (await confirm(context, s.controlEndsConfirm))
                          await controller.confirmEnds();
                      }())
                    : null,
              ),
            Expanded(
              child: Semantics(
                liveRegion: warning,
                child: Text(
                  timerText(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: warning || unknown
                        ? Colors.deepOrange
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
