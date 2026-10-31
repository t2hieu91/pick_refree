import 'package:flutter/material.dart';

import '../../application/preparation_store.dart';
import '../../l10n/generated/app_localizations.dart';

String handoverStatus(AppLocalizations s, Object? status) => switch (status) {
  'REQUESTED' => s.handoverRequested,
  'PREPARED' => s.handoverPrepared,
  'COMPLETED' => s.handoverCompleted,
  'CANCELLED' => s.handoverCancelled,
  'REVIEW' => s.forcedReview,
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
  var consent = request['status'] != 'REQUESTED';
  final confirmed = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => StatefulBuilder(
      builder: (dialogContext, update) => AlertDialog(
        title: Text(s.handoverTitle),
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
              Text(s.handoverHelp),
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
