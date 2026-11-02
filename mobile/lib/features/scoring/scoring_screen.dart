import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../application/match_controller.dart';
import '../../application/mobile_session.dart';
import '../../application/preparation_store.dart';
import '../preparation/normal_handover.dart';
import '../../core/locale/locale_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import 'court_view.dart';
import 'match_controls.dart';

class ScoringScreen extends StatefulWidget {
  const ScoringScreen({
    super.key,
    required this.store,
    required this.matchId,
    required this.localeController,
  });
  final PreparationStore store;
  final String matchId;
  final LocaleController localeController;
  @override
  State<ScoringScreen> createState() => _ScoringScreenState();
}

class _ScoringScreenState extends State<ScoringScreen>
    with WidgetsBindingObserver {
  late final MatchController controller;
  bool flipped = false;
  AppLocalizations get s => AppLocalizations.of(context);
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    controller = MatchController(widget.store, widget.matchId);
    unawaited(controller.open());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(controller.reload());
  }

  String status() {
    if (controller.handoverMode || controller.handoverFrozen)
      return s.handoverBlocked;
    if (controller.courtMoveMode || controller.courtMovePending)
      return s.courtMovePending;
    if (controller.busy) return s.scoreSaving;
    if (controller.error != null)
      return '${s.scoreNotSaved} (${controller.error})';
    if (!controller.grantValid) return s.prepGrantInvalid;
    if (controller.blocked) return s.scoreReconcile;
    if (controller.syncStatus == 'AUTH_REQUIRED') return s.prepAuthRequired;
    if (controller.syncStatus == 'OFFLINE')
      return '${s.scoreOffline}: ${controller.pending}';
    if (controller.pending > 0)
      return '${s.scorePending}: ${controller.pending}';
    return s.scoreSynced;
  }

  Future<void> explain() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.courtLegalPositions),
        content: Text(s.scoreCourtHelp),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(s.prepConfirm),
          ),
        ],
      ),
    );
  }

  Future<void> recoveryEvidence() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.recoveryEvidence),
        content: Text(s.recoveryEvidenceHelp),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(s.prepCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(s.prepConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      final evidence = await widget.store.exportRecoveryEvidence(
        widget.matchId,
      );
      await Clipboard.setData(ClipboardData(text: evidence));
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(s.recoveryEvidenceSent)));
    } catch (error) {
      controller.courtMoveFailure(error);
    }
  }

  Future<void> courtMove() async {
    if (controller.busy ||
        controller.courtMoveMode ||
        controller.pendingAction != null)
      return;
    controller.setCourtMoveMode(true);
    try {
      final pendingId = await widget.store.pendingCourtMove(widget.matchId);
      final moves = await widget.store.courtMoves(widget.matchId);
      final available = moves
          .where(
            (m) => pendingId != null
                ? m['id'] == pendingId
                : m['status'] == 'WAITING' && m['stale'] != true,
          )
          .toList();
      if (!mounted) return;
      if (available.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(s.courtMoveNone)));
        return;
      }
      final request = available.first;
      var physical = false;
      final confirmed = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, update) => AlertDialog(
            title: Text(
              pendingId == null ? s.courtMoveTitle : s.courtMoveRetry,
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${request['from_court_name']} → ${request['target_court_name']}',
                  ),
                  Text(request['reason'] as String),
                  Text(s.courtMoveHelp),
                  CheckboxListTile(
                    value: physical,
                    onChanged: (v) => update(() => physical = v ?? false),
                    title: Text(s.courtMovePhysical),
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(s.prepBack),
              ),
              FilledButton(
                onPressed: physical
                    ? () => Navigator.pop(dialogContext, true)
                    : null,
                child: Text(s.prepConfirm),
              ),
            ],
          ),
        ),
      );
      if (confirmed != true) return;
      await widget.store.confirmCourtMove(widget.matchId, request);
      await controller.reload();
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${s.courtMoveDone}: ${request['target_court_name']}',
            ),
          ),
        );
    } catch (e) {
      controller.courtMoveFailure(e);
    } finally {
      controller.setCourtMoveMode(false);
      await controller.poll();
    }
  }

  Future<void> handover() async {
    if (controller.busy ||
        controller.handoverMode ||
        controller.courtMoveMode ||
        controller.pendingAction != null)
      return;
    controller.setHandoverMode(true);
    try {
      await showNormalHandover(context, widget.store, widget.matchId);
      await controller.reload();
    } catch (e) {
      controller.courtMoveFailure(e);
    } finally {
      controller.setHandoverMode(false);
      await controller.poll();
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, child) {
      if (controller.state == null)
        return Scaffold(
          appBar: AppBar(title: Text(s.scoreTitle)),
          body: Center(
            child: controller.busy
                ? const CircularProgressIndicator()
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${s.scoreLoadFailed} (${controller.error})'),
                      TextButton(
                        onPressed: () => unawaited(controller.reload()),
                        child: Text(s.scoreRetry),
                      ),
                    ],
                  ),
          ),
        );
      final state = controller.document, e = controller.execution;
      final scores = object((e['game_scores'] as List).last);
      final source = widget.store.source(controller.package!),
          presentation = object(source['presentation']);
      final finished = e['lifecycle'] == 'FINISHED';
      final interruption = e['interruption'] as String;
      final phase = finished
          ? s.scoreFinished
          : interruption == 'CHANGE_ENDS_PENDING'
          ? s.scoreChangePending
          : interruption == 'TIMEOUT'
          ? s.scoreTimeout
          : interruption == 'PAUSED'
          ? s.scorePaused
          : s.scorePlaying;
      return PopScope(
        canPop: !controller.busy,
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Column(
                children: [
                  SizedBox(
                    height: 54,
                    child: Row(
                      children: [
                        IconButton(
                          tooltip: s.prepBack,
                          onPressed: controller.busy
                              ? null
                              : () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back),
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                '${s.prepTeamA}  ${scores['team_a_score']}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    s.scoreCall,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                  Text(
                                    state['score_call'] as String? ?? '—',
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '${scores['team_b_score']}  ${s.prepTeamB}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        DropdownButton<String>(
                          value: widget.localeController.languageCode,
                          items: [
                            DropdownMenuItem(
                              value: 'vi',
                              child: Text(
                                s.languageVietnamese,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'en',
                              child: Text(
                                s.languageEnglish,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null)
                              unawaited(widget.localeController.select(v));
                          },
                        ),
                        IconButton(
                          tooltip: s.prepFlip,
                          onPressed: () => setState(() => flipped = !flipped),
                          icon: const Icon(Icons.screen_rotation),
                        ),
                        IconButton(
                          tooltip: s.courtLegalPositions,
                          onPressed: () => unawaited(explain()),
                          icon: const Icon(Icons.info_outline),
                        ),
                        IconButton(
                          tooltip: s.courtMoveTitle,
                          onPressed:
                              controller.busy ||
                                  controller.courtMoveMode ||
                                  controller.handoverMode ||
                                  controller.handoverFrozen ||
                                  controller.pendingAction != null
                              ? null
                              : () => unawaited(courtMove()),
                          icon: const Icon(Icons.move_up),
                        ),
                        IconButton(
                          tooltip: s.handoverAndCorrectionTitle,
                          onPressed:
                              controller.busy ||
                                  controller.handoverMode ||
                                  controller.courtMoveMode ||
                                  controller.pendingAction != null
                              ? null
                              : () => unawaited(handover()),
                          icon: const Icon(Icons.swap_horiz),
                        ),
                        if (controller.package != null)
                          IconButton(
                            tooltip: s.recoveryEvidence,
                            onPressed: controller.busy
                                ? null
                                : () => unawaited(recoveryEvidence()),
                            icon: const Icon(Icons.fact_check_outlined),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30,
                    child: Row(
                      children: [
                        Icon(
                          controller.pending == 0
                              ? Icons.cloud_done_outlined
                              : Icons.cloud_upload_outlined,
                          size: 18,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            status(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (controller.error != null)
                          TextButton(
                            onPressed: controller.busy
                                ? null
                                : () => unawaited(
                                    controller.pendingAction == null
                                        ? controller.reload()
                                        : controller.retry(),
                                  ),
                            child: Text(s.scoreRetry),
                          ),
                        Text(
                          phase,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  MatchControls(controller: controller),
                  Expanded(
                    child: CourtView(
                      state: state,
                      presentation: presentation,
                      flipped: flipped,
                    ),
                  ),
                  if (finished)
                    SizedBox(
                      height: 24,
                      child: Text(
                        '${s.scoreWinner}: ${state['winner_team_id'] == controller.engine.context.teamAId ? s.prepTeamA : s.prepTeamB} · ${s.scoreLocalOnly}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  SizedBox(
                    height: 64,
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: FilledButton(
                              onPressed: controller.canRally
                                  ? () => unawaited(
                                      controller.rally(
                                        controller.engine.context.teamAId,
                                      ),
                                    )
                                  : null,
                              child: Text(
                                s.scoreRallyA,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: FilledButton(
                              onPressed: controller.canRally
                                  ? () => unawaited(
                                      controller.rally(
                                        controller.engine.context.teamBId,
                                      ),
                                    )
                                  : null,
                              child: Text(
                                s.scoreRallyB,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
