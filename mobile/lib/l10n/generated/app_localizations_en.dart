// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pickle Referee';

  @override
  String get appDescription => 'Pickleball tournament operations';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageNotSaved =>
      'Could not save the language preference. It still applies for this session.';

  @override
  String get errorUnknown =>
      'Could not complete the request. Please try again.';

  @override
  String errorReference(String id) {
    return 'Reference: $id';
  }

  @override
  String get prepTitle => 'Match preparation';

  @override
  String get prepServer => 'Backend address';

  @override
  String get prepUsername => 'Username';

  @override
  String get prepPassword => 'Password';

  @override
  String get prepLogin => 'Sign in';

  @override
  String get prepLogout => 'Sign out';

  @override
  String get prepReload => 'Refresh assignments';

  @override
  String get prepReloaded => 'Assignments refreshed from server.';

  @override
  String get prepSessionNote =>
      'Local data belongs to this account and device. API session and offline authority are separate.';

  @override
  String get prepLogoutWarning =>
      'Sign out and retain pending local data? A new login creates a new device binding; old data requires reconciliation before continuation.';

  @override
  String get prepForget => 'Forget local credentials';

  @override
  String get prepForgetWarning =>
      'Forget only local credentials when server logout is unavailable? The server session remains unrevoked. Scoring data is retained; a new login does not transfer the old device authority.';

  @override
  String get prepCancel => 'Cancel';

  @override
  String get prepConfirm => 'Confirm';

  @override
  String get prepEmpty =>
      'No downloaded assignments. Connect and refresh assignments.';

  @override
  String get prepDownloaded => 'Package on device';

  @override
  String get prepNotDownloaded =>
      'Not offline ready — download the match package.';

  @override
  String get prepBack => 'Assignments';

  @override
  String get prepMatch => 'Match ID';

  @override
  String get prepCourt => 'Court';

  @override
  String get prepRound => 'Round';

  @override
  String get prepPlanned => 'Planned time';

  @override
  String get prepRules => 'Rules';

  @override
  String get prepState => 'State';

  @override
  String get prepUnspecified => 'Unspecified';

  @override
  String get prepTeamA => 'Team A';

  @override
  String get prepTeamB => 'Team B';

  @override
  String get prepAccept => 'Accept assignment';

  @override
  String get prepDownload => 'Download offline package';

  @override
  String get prepCheckPackage => 'Check package with server';

  @override
  String get prepPermission => 'Capability';

  @override
  String get prepExpires => 'Expires UTC';

  @override
  String get prepOfflineNote =>
      'SETUP_ONLY permits preparation; EXECUTE_MATCH is needed to start. Cached data does not prove current authority. Unsent progress is not an official result.';

  @override
  String get prepSavedPending =>
      'Setup saved locally; server acceptance is not confirmed. Connect and sync before acquiring execution authority.';

  @override
  String get prepSetupAccepted =>
      'A server-accepted setup is available. Inspect local state before continuing.';

  @override
  String get prepSync => 'Sync';

  @override
  String get prepPending =>
      'An operation is pending or uncertain. Retry the original operation without editing its data.';

  @override
  String get prepInspectLocal => 'Inspect local data';

  @override
  String get prepLocalState => 'Local state';

  @override
  String get prepAcquire => 'Acquire execution authority';

  @override
  String get prepAcquireConfirm =>
      'Correct court, all four players present, and setup matches the physical court? This online request reserves court and resources under server authority.';

  @override
  String get prepStart => 'Start match';

  @override
  String get prepStartConfirm =>
      'Start with the confirmed setup and score call 0–0–2? Saved status is shown only after the transaction commits.';

  @override
  String get prepStarted =>
      'Start event saved locally at 0–0–2. You can open the scoring court.';

  @override
  String get prepConfirmMatch => 'Correct match, court and rules confirmed';

  @override
  String get prepPresent => 'Present';

  @override
  String get prepTossWinner => 'Coin toss / fair-method winner';

  @override
  String get prepTossChoice => 'Winner’s choice';

  @override
  String get prepServe => 'Serve first';

  @override
  String get prepReceive => 'Receive first';

  @override
  String get prepEndA => 'Physical end END_A';

  @override
  String get prepEndB => 'Physical end END_B';

  @override
  String get prepDefer => 'Defer choice';

  @override
  String get prepStartingA => 'Team A starting server';

  @override
  String get prepStartingB => 'Team B starting server';

  @override
  String get prepFirstServe => 'Actual first serving team';

  @override
  String get prepTeamAEnd => 'Team A physical end';

  @override
  String get prepPreview => 'Court preview';

  @override
  String get prepFlip => 'Flip view';

  @override
  String get prepLeft => 'Left cell';

  @override
  String get prepRight => 'Right cell';

  @override
  String get prepServerPlayer => 'SERVER';

  @override
  String get prepReceiverPlayer => 'RECEIVER';

  @override
  String get prepPositionNote =>
      'Left/right are from each team facing the net. The two cards represent physical ends; flipping the view does not change serving rights or setup data.';

  @override
  String get prepConfirmPreview =>
      'All four players, server/receiver and physical ends checked';

  @override
  String get prepSaveSetup => 'Save setup locally';

  @override
  String get prepAuthRequired =>
      'API authentication is required; local scoring data is retained.';

  @override
  String get prepGrantInvalid =>
      'Authority is invalid, expired or has a different binding. Authority is not automatically renewed.';

  @override
  String get prepIncomplete =>
      'Match data, four players, rules or court are incomplete.';

  @override
  String get prepRevisionConflict =>
      'Server data changed. Reconcile the pending operation before starting another.';

  @override
  String get prepForbidden =>
      'This account or device is not authorized for this match.';

  @override
  String get prepInvalidSetup =>
      'Confirm the match, all four players, consistent toss/choices and preview.';

  @override
  String get prepStorageError =>
      'Secure credential storage failed. Stop and sign in again.';

  @override
  String get prepFailure =>
      'Unable to complete. Check connectivity or storage; pending data is retained.';

  @override
  String get prepPendingCount => 'Pending events';

  @override
  String get scoreTitle => 'Score match';

  @override
  String get scoreOpen => 'Open scoring court';

  @override
  String get scoreCall => 'Score call';

  @override
  String get scoreRallyA => 'Team A wins rally';

  @override
  String get scoreRallyB => 'Team B wins rally';

  @override
  String get scoreSaving => 'Saving on device…';

  @override
  String get scoreNotSaved => 'Not saved — stop and retry';

  @override
  String get scoreReconcile => 'Reconciliation required — data retained';

  @override
  String get scorePending => 'Events awaiting sync';

  @override
  String get scoreSynced => 'Synced';

  @override
  String get scoreRetry => 'Retry';

  @override
  String get scoreLoadFailed => 'Cannot recover match; data retained';

  @override
  String get scoreFinished => 'Finished locally';

  @override
  String get scorePlaying => 'Playing';

  @override
  String get scoreChangePending => 'Confirm physical end change';

  @override
  String get scoreTimeout => 'Time-out';

  @override
  String get scorePaused => 'Paused';

  @override
  String get scoreWinner => 'Winner';

  @override
  String get scoreLocalOnly => 'Not an official result';

  @override
  String get courtLegalPositions => 'Legal serving / receiving cells';

  @override
  String get scoreCourtHelp =>
      'Names and cells show legal serve/receive positions, not tracked movement or inferred stacking. The arrow indicates the diagonal serve to the receiver. Flipping the view does not change physical ends, scores or serving rights. The two rally-win buttons use the engine; state changes appear only after durable storage.';

  @override
  String get scoreOffline => 'Offline — pending events';

  @override
  String get controlTimeoutA => 'Time-out A';

  @override
  String get controlTimeoutB => 'Time-out B';

  @override
  String get controlTimeoutConfirmA =>
      'Team A requests a standard time-out? Quota is consumed only after durable storage.';

  @override
  String get controlTimeoutConfirmB =>
      'Team B requests a standard time-out? Quota is consumed only after durable storage.';

  @override
  String get controlPause => 'Pause';

  @override
  String get controlReason => 'Reason (at least 3 characters)';

  @override
  String get controlResume => 'Confirm resume';

  @override
  String get controlResumeConfirm =>
      'Have you checked elapsed time and physical readiness to resume? If the clock is unverified after restart, check an external time source. Timer expiry never resumes play automatically.';

  @override
  String get controlConfirmEnds => 'Physical ends changed';

  @override
  String get controlEndsConfirm =>
      'Have both teams physically changed ends? Physical ends change only after this confirmation is saved; scores, server and serving rights stay unchanged.';

  @override
  String get controlClockUnknown =>
      'Clock unverified — check elapsed time before resuming';

  @override
  String get controlPauseNoQuota =>
      'Separate pause — no standard time-out charged';

  @override
  String get controlExpired => 'Expired — confirmation required';

  @override
  String get controlLast15 => 'Last 15 seconds — referee confirms resume';

  @override
  String get controlQuotaNote =>
      'Remaining per game; pause/end change uses no quota';

  @override
  String get controlSingleGameDone =>
      'Single-game profile completed; there is no next game. Official result is not confirmed.';

  @override
  String get courtMoveTitle => 'Confirm court move';

  @override
  String get courtMoveRetry => 'Retry court move confirmation';

  @override
  String get courtMoveNone => 'No valid court move request is waiting.';

  @override
  String get courtMovePending =>
      'Finish court move confirmation;scoring actions are locked.';

  @override
  String get courtMoveHelp =>
      'Confirm only after reaching the requested court. Connectivity and a fully synchronized queue are required. Scores,teams and history are preserved. The target court is checked again at confirmation.';

  @override
  String get courtMovePhysical =>
      'I checked the requested court and confirm its physical availability.';

  @override
  String get courtMoveDone => 'Court moved and new execution grant received';

  @override
  String get handoverTitle => 'Normal handover';

  @override
  String get handoverIncoming => 'Incoming handovers';

  @override
  String get handoverNone => 'No applicable handover request.';

  @override
  String get handoverHelp =>
      'The old device stops creating events and synchronizes before confirming. Scoring stays frozen until the recipient accepts or Admin cancels. Keep all data; never unfreeze automatically when offline.';

  @override
  String get handoverRequested => 'Awaiting old-device consent';

  @override
  String get handoverPrepared =>
      'Old device frozen and synchronized; awaiting recipient';

  @override
  String get handoverCompleted => 'Ownership transferred';

  @override
  String get handoverCancelled => 'Admin cancelled the request';

  @override
  String get handoverBlocked =>
      'Scoring is frozen for handover; reconcile with the server.';

  @override
  String get handoverPrepare => 'Synchronize and confirm handover';

  @override
  String get handoverRefresh => 'Reconcile handover status';

  @override
  String get handoverAccept => 'Accept on this device / retry';

  @override
  String get handoverOldConsent =>
      'I agree to stop scoring and hand over after all data is synchronized.';

  @override
  String get handoverRecipientConsent =>
      'Accept the match on this device from the synchronized state? Score only after the new snapshot and grant have been saved successfully.';

  @override
  String get forcedTitle => 'Forced handover and reconciliation';

  @override
  String get forcedReview => 'Scoring locked pending Admin reconciliation';

  @override
  String get forcedEvidenceRetained =>
      'Unsent data is retained as evidence and is never automatically added to the official score.';

  @override
  String get forcedRecipientConsent =>
      'I have checked the Admin-approved state and confirmed the physical court, all players and referee. Accept scoring on this device only after the new snapshot and grant are saved?';

  @override
  String get controlUndo => 'Undo rally';

  @override
  String get controlReplay => 'Replay rally';

  @override
  String get controlUndoHelp =>
      'Undo the latest effective rally and restore the complete score, serving and positions. Cannot cross a time-out, pause, end change, handover, correction or match finish. History is retained.';

  @override
  String get controlReplayHelp =>
      'Record a replay without changing the score, server, receiver or positions.';

  @override
  String get controlOptionalReason => 'Reason (optional)';

  @override
  String get handoverAndCorrectionTitle => 'Handover / correction';

  @override
  String get correctionTitle => 'In-match correction';

  @override
  String get correctionApproved =>
      'Admin approved; awaiting new state acceptance';

  @override
  String get correctionHelp =>
      'Freeze scoring and fully synchronize before confirming. Admin previews and approves the complete state. Accept the new grant on this same device before continuing.';

  @override
  String get correctionRecipientConsent =>
      'I have checked the complete before/after states against the court, players and timing. Apply the Admin-approved state on this device?';

  @override
  String get correctionBefore => 'Before correction';

  @override
  String get correctionAfter => 'After correction';

  @override
  String get correctionAccept => 'Accept new state / retry';

  @override
  String get correctionNotStarted => 'Not started';

  @override
  String get correctionPlaying => 'Playing';

  @override
  String get correctionFinished => 'Finished';

  @override
  String get correctionTimeOut => 'Time-out active';

  @override
  String get correctionPendingEnds => 'End change pending';

  @override
  String get correctionNoInterruption => 'No interruption';

  @override
  String get correctionTimerStart => 'Interruption started';

  @override
  String get resultTitle => 'Match result / submit';

  @override
  String get resultGames => 'Total games';

  @override
  String get resultGameWins => 'Games won A – B';

  @override
  String get resultWinner => 'Winner';

  @override
  String get resultSubmitConfirm =>
      'Confirm every game score and winner? Submission is saved at the end of the queue and seals scoring. Backend ACK follows complete validation; ACK is not official confirmation.';

  @override
  String get resultSend => 'Confirm submission';

  @override
  String get resultLocal => 'Finished locally; result not submitted';

  @override
  String get resultPending => 'Submission saved; awaiting Backend ACK';

  @override
  String get resultAcknowledged =>
      'Backend received; awaiting official confirmation';

  @override
  String get recoveryEvidence => 'Export post-restore evidence';

  @override
  String get recoveryEvidenceHelp =>
      'Copy ACKed and pending history for the Admin recovery page. It contains match data; share only with an authorized Admin. No points are replayed or device data deleted.';

  @override
  String get recoveryEvidenceSent =>
      'Evidence copied. Give it to your Admin for reconciliation and keep device data.';
}
