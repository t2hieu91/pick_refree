import 'dart:async';

import 'package:flutter/material.dart';

import '../../application/match_controller.dart';
import '../../application/mobile_session.dart';
import '../../l10n/generated/app_localizations.dart';

/// Timer observation never writes an event. Each resume/end swap is an explicit
/// referee command, with durable write feedback owned by the match controller.
class MatchControls extends StatelessWidget {
  const MatchControls({super.key, required this.controller});
  final MatchController controller;

  Future<void> finalResult(BuildContext context) async {
    final s = AppLocalizations.of(context), e = controller.execution;
    final games = (e['game_scores'] as List).map(object).toList();
    final a = controller.engine.context.teamAId;
    final winner = controller.document['winner_team_id'] == a
        ? s.prepTeamA
        : s.prepTeamB;
    final aw = games
        .where((g) => (g['team_a_score'] as int) > (g['team_b_score'] as int))
        .length;
    final bw = games.length - aw;
    final frozen = object(
      object(controller.package!['manifest'])['frozen_input'],
    );
    final presentation = object(frozen['presentation']);
    String players(String key) => (presentation[key] as List)
        .map((p) => object(p)['display_name'])
        .join(', ');
    final send = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(s.resultTitle),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${s.prepTeamA}: ${players('players_a')}'),
            Text('${s.prepTeamB}: ${players('players_b')}'),
            Text('${s.resultGames}: ${games.length}'),
            for (final g in games)
              Text(
                '${g['game_number']}: ${g['team_a_score']} – ${g['team_b_score']}',
              ),
            Text('${s.resultGameWins}: $aw – $bw'),
            Text('${s.resultWinner}: $winner'),
            Text(
              controller.resultAcknowledged
                  ? s.resultAcknowledged
                  : controller.resultSubmitted
                  ? s.resultPending
                  : s.resultLocal,
            ),
            if (controller.canSubmitResult) Text(s.resultSubmitConfirm),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.prepCancel),
          ),
          if (controller.canSubmitResult)
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(s.resultSend),
            ),
        ],
      ),
    );
    if (send == true) await controller.submitResult();
  }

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

  Future<void> undoOrReplay(BuildContext context, {required bool undo}) async {
    final s = AppLocalizations.of(context), reason = TextEditingController();
    final target = controller.undoTargetId;
    final value = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          scrollable: true,
          title: Text(undo ? s.controlUndo : s.controlReplay),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(undo ? s.controlUndoHelp : s.controlReplayHelp),
              TextField(
                controller: reason,
                maxLength: 1000,
                decoration: InputDecoration(
                  labelText: undo ? s.controlReason : s.controlOptionalReason,
                ),
                onChanged: (_) => update(() {}),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(s.prepCancel),
            ),
            FilledButton(
              onPressed: undo && reason.text.trim().length < 3
                  ? null
                  : () => Navigator.pop(ctx, reason.text.trim()),
              child: Text(s.prepConfirm),
            ),
          ],
        ),
      ),
    );
    if (value != null) {
      if (undo && target != null) {
        await controller.undo(target, value);
      }
      if (!undo) {
        await controller.replay(value.isEmpty ? null : value);
      }
    }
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
        child: Row(
          children: [
            Expanded(
              child: Text(
                controller.resultAcknowledged
                    ? s.resultAcknowledged
                    : controller.resultSubmitted
                    ? s.resultPending
                    : s.resultLocal,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            button(
              s.resultTitle,
              controller.busy ? null : () => unawaited(finalResult(context)),
            ),
          ],
        ),
      );
    final quota = controller.engine.context.timeoutQuota;
    final bar = Row(
      children: [
        if (interruption == 'NONE') ...[
          button(
            s.controlUndo,
            controller.canUndo
                ? () => unawaited(undoOrReplay(context, undo: true))
                : null,
          ),
          button(
            s.controlReplay,
            controller.canRally
                ? () => unawaited(undoOrReplay(context, undo: false))
                : null,
          ),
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
          Padding(
            padding: const EdgeInsets.only(left: 12),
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
    );
    return SizedBox(
      height: 44,
      child: interruption == 'NONE'
          ? SingleChildScrollView(scrollDirection: Axis.horizontal, child: bar)
          : bar,
    );
  }
}
