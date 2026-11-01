import 'package:flutter/material.dart';

import '../../application/mobile_session.dart';
import '../../application/preparation_store.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../scoring/scoring_engine.dart' show JsonMap;
import '../scoring/court_view.dart';

String handoverStatus(AppLocalizations s, Object? status) => switch (status) {
  'REQUESTED' => s.handoverRequested,
  'PREPARED' => s.handoverPrepared,
  'COMPLETED' => s.handoverCompleted,
  'CANCELLED' => s.handoverCancelled,
  'REVIEW' => s.forcedReview,
  'APPROVED' => s.correctionApproved,
  _ => s.handoverBlocked,
};

/// Both preparation and scoring use the same voluntary old-owner consent UI.
Future<void> showNormalHandover(
  BuildContext context,
  PreparationStore store,
  String id,
) async {
  final s = AppLocalizations.of(context);
  final request = await store.outgoingHandover(id);
  if (!context.mounted) return;
  if (request == null) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(s.handoverNone)));
    return;
  }
  if (request['handover_kind'] == 'FORCED') {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.forcedTitle),
        content: Text(
          '${s.forcedReview}\n${request['reason']}\n${s.forcedEvidenceRetained}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(s.prepBack),
          ),
        ],
      ),
    );
    return;
  }
  final correction = request['handover_kind'] == 'CORRECTION';
  if (correction && {'APPROVED', 'COMPLETED'}.contains(request['status'])) {
    final frozen = object(request['frozen_input']),
        presentation = object(frozen['presentation']);
    Widget stateCard(String title, JsonMap state) {
      final e = object(state['execution']), timer = state['timer'];
      final phase = switch (e['lifecycle']) {
        'NOT_STARTED' => s.correctionNotStarted,
        'FINISHED' => s.correctionFinished,
        _ => s.correctionPlaying,
      };
      final interruption = switch (e['interruption']) {
        'TIMEOUT' => s.correctionTimeOut,
        'PAUSED' => s.controlPause,
        'CHANGE_ENDS_PENDING' => s.correctionPendingEnds,
        _ => s.correctionNoInterruption,
      };
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title: ${object((e['game_scores'] as List).last)['team_a_score']}–${object((e['game_scores'] as List).last)['team_b_score']} · ${state['score_call'] ?? phase}',
          ),
          Text('$phase · $interruption'),
          Text(
            '${s.controlTimeoutA}: ${e['timeouts_used_a']} · ${s.controlTimeoutB}: ${e['timeouts_used_b']}',
          ),
          if (timer is Map)
            Text('${s.correctionTimerStart}: ${timer['started_at']}'),
          SizedBox(
            width: 600,
            height: 210,
            child: CourtView(
              state: state,
              presentation: presentation,
              flipped: false,
            ),
          ),
        ],
      );
    }

    final accepted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.correctionTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(s.correctionRecipientConsent),
              Text(request['reason'] as String),
              if (request['evidence_source'] != null)
                Text(request['evidence_source'] as String),
              stateCard(s.correctionBefore, object(request['before_state'])),
              stateCard(s.correctionAfter, object(request['full_state'])),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.prepCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.correctionAccept),
          ),
        ],
      ),
    );
    if (accepted == true) await store.acceptHandover(request);
    return;
  }
  var consent = request['status'] != 'REQUESTED';
  final confirmed = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => StatefulBuilder(
      builder: (dialogContext, update) => AlertDialog(
        title: Text(correction ? s.correctionTitle : s.handoverTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${request['owner_referee_name']} → ${request['target_referee_name']}',
              ),
              Text(
                '${request['division_name']} · ${request['court_name'] ?? s.prepUnspecified}',
              ),
              Text(handoverStatus(s, request['status'])),
              Text(request['reason'] as String),
              Text(correction ? s.correctionHelp : s.handoverHelp),
              if (request['status'] == 'REQUESTED')
                CheckboxListTile(
                  value: consent,
                  onChanged: (v) => update(() => consent = v ?? false),
                  title: Text(s.handoverOldConsent),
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
            onPressed: consent
                ? () => Navigator.pop(dialogContext, true)
                : null,
            child: Text(
              request['status'] == 'REQUESTED'
                  ? s.handoverPrepare
                  : s.handoverRefresh,
            ),
          ),
        ],
      ),
    ),
  );
  if (confirmed == true) await store.prepareHandover(id, request);
}
