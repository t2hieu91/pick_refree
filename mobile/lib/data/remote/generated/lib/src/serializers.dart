//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_import

import 'package:one_of_serializer/any_of_serializer.dart';
import 'package:one_of_serializer/one_of_serializer.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:built_value/iso_8601_date_time_serializer.dart';
import 'package:pickle_referee_api/src/date_serializer.dart';
import 'package:pickle_referee_api/src/model/date.dart';

import 'package:pickle_referee_api/src/model/accepted_receipt.dart';
import 'package:pickle_referee_api/src/model/acquire_execution_command.dart';
import 'package:pickle_referee_api/src/model/api_error.dart';
import 'package:pickle_referee_api/src/model/api_error_details.dart';
import 'package:pickle_referee_api/src/model/assignment_create.dart';
import 'package:pickle_referee_api/src/model/assignment_history_view.dart';
import 'package:pickle_referee_api/src/model/assignment_transition.dart';
import 'package:pickle_referee_api/src/model/assignment_view.dart';
import 'package:pickle_referee_api/src/model/assignment_warning.dart';
import 'package:pickle_referee_api/src/model/bracket_change_apply.dart';
import 'package:pickle_referee_api/src/model/bracket_change_command.dart';
import 'package:pickle_referee_api/src/model/bracket_change_preview.dart';
import 'package:pickle_referee_api/src/model/bracket_create_command.dart';
import 'package:pickle_referee_api/src/model/bracket_diagnostic.dart';
import 'package:pickle_referee_api/src/model/bracket_match_draft.dart';
import 'package:pickle_referee_api/src/model/bracket_match_view.dart';
import 'package:pickle_referee_api/src/model/bracket_override_decision.dart';
import 'package:pickle_referee_api/src/model/bracket_resolve_command.dart';
import 'package:pickle_referee_api/src/model/bracket_slot.dart';
import 'package:pickle_referee_api/src/model/bracket_slot_view.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:pickle_referee_api/src/model/bracket_structure_command.dart';
import 'package:pickle_referee_api/src/model/bracket_structure_preview.dart';
import 'package:pickle_referee_api/src/model/bracket_template_command.dart';
import 'package:pickle_referee_api/src/model/bracket_template_preview.dart';
import 'package:pickle_referee_api/src/model/bracket_view.dart';
import 'package:pickle_referee_api/src/model/bye_payload.dart';
import 'package:pickle_referee_api/src/model/bye_source.dart';
import 'package:pickle_referee_api/src/model/candidates_inner.dart';
import 'package:pickle_referee_api/src/model/checkout_command.dart';
import 'package:pickle_referee_api/src/model/checkout_preview.dart';
import 'package:pickle_referee_api/src/model/command.dart';
import 'package:pickle_referee_api/src/model/config_apply_command.dart';
import 'package:pickle_referee_api/src/model/config_preview_command.dart';
import 'package:pickle_referee_api/src/model/config_preview_view.dart';
import 'package:pickle_referee_api/src/model/config_version_view.dart';
import 'package:pickle_referee_api/src/model/correction_accept.dart';
import 'package:pickle_referee_api/src/model/correction_approval.dart';
import 'package:pickle_referee_api/src/model/correction_candidate.dart';
import 'package:pickle_referee_api/src/model/correction_payload.dart';
import 'package:pickle_referee_api/src/model/correction_preview.dart';
import 'package:pickle_referee_api/src/model/correction_proposal.dart';
import 'package:pickle_referee_api/src/model/correction_view.dart';
import 'package:pickle_referee_api/src/model/court_create.dart';
import 'package:pickle_referee_api/src/model/court_metadata_view.dart';
import 'package:pickle_referee_api/src/model/court_move_confirm.dart';
import 'package:pickle_referee_api/src/model/court_move_request.dart';
import 'package:pickle_referee_api/src/model/court_move_view.dart';
import 'package:pickle_referee_api/src/model/court_update.dart';
import 'package:pickle_referee_api/src/model/court_view.dart';
import 'package:pickle_referee_api/src/model/dashboard_match.dart';
import 'package:pickle_referee_api/src/model/dashboard_snapshot.dart';
import 'package:pickle_referee_api/src/model/direct_team_payload.dart';
import 'package:pickle_referee_api/src/model/direct_team_source.dart';
import 'package:pickle_referee_api/src/model/division_create.dart';
import 'package:pickle_referee_api/src/model/division_update.dart';
import 'package:pickle_referee_api/src/model/division_view.dart';
import 'package:pickle_referee_api/src/model/end_change_candidate.dart';
import 'package:pickle_referee_api/src/model/end_change_payload.dart';
import 'package:pickle_referee_api/src/model/error_code.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:pickle_referee_api/src/model/forced_accept.dart';
import 'package:pickle_referee_api/src/model/forced_handover_view.dart';
import 'package:pickle_referee_api/src/model/forced_reconciliation.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:pickle_referee_api/src/model/game_setup.dart';
import 'package:pickle_referee_api/src/model/group_create.dart';
import 'package:pickle_referee_api/src/model/group_generation_command.dart';
import 'package:pickle_referee_api/src/model/group_generation_preview.dart';
import 'package:pickle_referee_api/src/model/group_generation_preview_command.dart';
import 'package:pickle_referee_api/src/model/group_membership_command.dart';
import 'package:pickle_referee_api/src/model/group_order_apply_command.dart';
import 'package:pickle_referee_api/src/model/group_order_preview.dart';
import 'package:pickle_referee_api/src/model/group_order_search_command.dart';
import 'package:pickle_referee_api/src/model/group_pair_view.dart';
import 'package:pickle_referee_api/src/model/group_rank_payload.dart';
import 'package:pickle_referee_api/src/model/group_rank_source.dart';
import 'package:pickle_referee_api/src/model/group_result_source.dart';
import 'package:pickle_referee_api/src/model/group_standing_row.dart';
import 'package:pickle_referee_api/src/model/group_standings_view.dart';
import 'package:pickle_referee_api/src/model/group_view.dart';
import 'package:pickle_referee_api/src/model/http_validation_error.dart';
import 'package:pickle_referee_api/src/model/handover_accept.dart';
import 'package:pickle_referee_api/src/model/handover_evidence.dart';
import 'package:pickle_referee_api/src/model/handover_prepare.dart';
import 'package:pickle_referee_api/src/model/handover_request.dart';
import 'package:pickle_referee_api/src/model/handover_view.dart';
import 'package:pickle_referee_api/src/model/health_response.dart';
import 'package:pickle_referee_api/src/model/journal_change.dart';
import 'package:pickle_referee_api/src/model/journal_envelope.dart';
import 'package:pickle_referee_api/src/model/journal_replay.dart';
import 'package:pickle_referee_api/src/model/lifecycle_command.dart';
import 'package:pickle_referee_api/src/model/location_inner.dart';
import 'package:pickle_referee_api/src/model/login_command.dart';
import 'package:pickle_referee_api/src/model/login_response.dart';
import 'package:pickle_referee_api/src/model/logout_response.dart';
import 'package:pickle_referee_api/src/model/loser_source.dart';
import 'package:pickle_referee_api/src/model/match_command.dart';
import 'package:pickle_referee_api/src/model/match_history.dart';
import 'package:pickle_referee_api/src/model/match_preparation.dart';
import 'package:pickle_referee_api/src/model/match_source_payload.dart';
import 'package:pickle_referee_api/src/model/match_state.dart';
import 'package:pickle_referee_api/src/model/model_source.dart';
import 'package:pickle_referee_api/src/model/offline_grant_view.dart';
import 'package:pickle_referee_api/src/model/offline_package.dart';
import 'package:pickle_referee_api/src/model/pause_end_candidate.dart';
import 'package:pickle_referee_api/src/model/pause_start_candidate.dart';
import 'package:pickle_referee_api/src/model/player_create.dart';
import 'package:pickle_referee_api/src/model/player_update.dart';
import 'package:pickle_referee_api/src/model/player_view.dart';
import 'package:pickle_referee_api/src/model/policy_details.dart';
import 'package:pickle_referee_api/src/model/policy_selection_payload.dart';
import 'package:pickle_referee_api/src/model/policy_selection_source.dart';
import 'package:pickle_referee_api/src/model/preparation_player.dart';
import 'package:pickle_referee_api/src/model/presence_command.dart';
import 'package:pickle_referee_api/src/model/presence_view.dart';
import 'package:pickle_referee_api/src/model/processing_status.dart';
import 'package:pickle_referee_api/src/model/rally_candidate.dart';
import 'package:pickle_referee_api/src/model/rally_payload.dart';
import 'package:pickle_referee_api/src/model/reason_payload.dart';
import 'package:pickle_referee_api/src/model/recovery_decision.dart';
import 'package:pickle_referee_api/src/model/recovery_details.dart';
import 'package:pickle_referee_api/src/model/recovery_intake.dart';
import 'package:pickle_referee_api/src/model/recovery_review.dart';
import 'package:pickle_referee_api/src/model/referee_create.dart';
import 'package:pickle_referee_api/src/model/referee_update.dart';
import 'package:pickle_referee_api/src/model/referee_view.dart';
import 'package:pickle_referee_api/src/model/refresh_command.dart';
import 'package:pickle_referee_api/src/model/registration_command.dart';
import 'package:pickle_referee_api/src/model/registration_warning.dart';
import 'package:pickle_referee_api/src/model/release_execution_command.dart';
import 'package:pickle_referee_api/src/model/replay_candidate.dart';
import 'package:pickle_referee_api/src/model/result_confirmation.dart';
import 'package:pickle_referee_api/src/model/result_impact_apply.dart';
import 'package:pickle_referee_api/src/model/result_impact_command.dart';
import 'package:pickle_referee_api/src/model/result_impact_context.dart';
import 'package:pickle_referee_api/src/model/result_impact_preview.dart';
import 'package:pickle_referee_api/src/model/result_record.dart';
import 'package:pickle_referee_api/src/model/result_review.dart';
import 'package:pickle_referee_api/src/model/revision_details.dart';
import 'package:pickle_referee_api/src/model/rule_profile_view.dart';
import 'package:pickle_referee_api/src/model/schedule_apply_command.dart';
import 'package:pickle_referee_api/src/model/schedule_conflict.dart';
import 'package:pickle_referee_api/src/model/schedule_entry_view.dart';
import 'package:pickle_referee_api/src/model/schedule_participants.dart';
import 'package:pickle_referee_api/src/model/schedule_plan_command.dart';
import 'package:pickle_referee_api/src/model/schedule_preview.dart';
import 'package:pickle_referee_api/src/model/scope_grant.dart';
import 'package:pickle_referee_api/src/model/sequence_details.dart';
import 'package:pickle_referee_api/src/model/session_view.dart';
import 'package:pickle_referee_api/src/model/setup_candidate.dart';
import 'package:pickle_referee_api/src/model/setup_payload.dart';
import 'package:pickle_referee_api/src/model/standing_decision_command.dart';
import 'package:pickle_referee_api/src/model/standing_decision_view.dart';
import 'package:pickle_referee_api/src/model/standing_refresh_command.dart';
import 'package:pickle_referee_api/src/model/start_candidate.dart';
import 'package:pickle_referee_api/src/model/submit_candidate.dart';
import 'package:pickle_referee_api/src/model/submit_payload.dart';
import 'package:pickle_referee_api/src/model/team_create.dart';
import 'package:pickle_referee_api/src/model/team_roster_preview_command.dart';
import 'package:pickle_referee_api/src/model/team_roster_preview_view.dart';
import 'package:pickle_referee_api/src/model/team_roster_update.dart';
import 'package:pickle_referee_api/src/model/team_view.dart';
import 'package:pickle_referee_api/src/model/timeout_end_candidate.dart';
import 'package:pickle_referee_api/src/model/timeout_start_candidate.dart';
import 'package:pickle_referee_api/src/model/timeout_start_payload.dart';
import 'package:pickle_referee_api/src/model/timer_end_payload.dart';
import 'package:pickle_referee_api/src/model/tournament_create.dart';
import 'package:pickle_referee_api/src/model/tournament_update.dart';
import 'package:pickle_referee_api/src/model/tournament_view.dart';
import 'package:pickle_referee_api/src/model/transition_details.dart';
import 'package:pickle_referee_api/src/model/undo_candidate.dart';
import 'package:pickle_referee_api/src/model/undo_payload.dart';
import 'package:pickle_referee_api/src/model/upload_command.dart';
import 'package:pickle_referee_api/src/model/upload_response.dart';
import 'package:pickle_referee_api/src/model/validation_details.dart';
import 'package:pickle_referee_api/src/model/validation_error.dart';
import 'package:pickle_referee_api/src/model/validation_issue.dart';
import 'package:pickle_referee_api/src/model/winner_source.dart';

part 'serializers.g.dart';

@SerializersFor([
  AcceptedReceipt,
  AcquireExecutionCommand,
  ApiError,
  ApiErrorDetails,
  AssignmentCreate,
  AssignmentHistoryView,
  AssignmentTransition,
  AssignmentView,
  AssignmentWarning,
  BracketChangeApply,
  BracketChangeCommand,
  BracketChangePreview,
  BracketCreateCommand,
  BracketDiagnostic,
  BracketMatchDraft,
  BracketMatchView,
  BracketOverrideDecision,
  BracketResolveCommand,
  BracketSlot,
  BracketSlotView,
  BracketSourceDependency,
  BracketStructureCommand,
  BracketStructurePreview,
  BracketTemplateCommand,
  BracketTemplatePreview,
  BracketView,
  ByePayload,
  ByeSource,
  CandidatesInner,
  CheckoutCommand,
  CheckoutPreview,
  Command,
  ConfigApplyCommand,
  ConfigPreviewCommand,
  ConfigPreviewView,
  ConfigVersionView,
  CorrectionAccept,
  CorrectionApproval,
  CorrectionCandidate,
  CorrectionPayload,
  CorrectionPreview,
  CorrectionProposal,
  CorrectionView,
  CourtCreate,
  CourtMetadataView,
  CourtMoveConfirm,
  CourtMoveRequest,
  CourtMoveView,
  CourtUpdate,
  CourtView,
  DashboardMatch,
  DashboardSnapshot,
  DirectTeamPayload,
  DirectTeamSource,
  DivisionCreate,
  DivisionUpdate,
  DivisionView,
  EndChangeCandidate,
  EndChangePayload,
  ErrorCode,
  ExecutionHead,
  ForcedAccept,
  ForcedHandoverView,
  ForcedReconciliation,
  GameScore,
  GameSetup,
  GroupCreate,
  GroupGenerationCommand,
  GroupGenerationPreview,
  GroupGenerationPreviewCommand,
  GroupMembershipCommand,
  GroupOrderApplyCommand,
  GroupOrderPreview,
  GroupOrderSearchCommand,
  GroupPairView,
  GroupRankPayload,
  GroupRankSource,
  GroupResultSource,
  GroupStandingRow,
  GroupStandingsView,
  GroupView,
  HTTPValidationError,
  HandoverAccept,
  HandoverEvidence,
  HandoverPrepare,
  HandoverRequest,
  HandoverView,
  HealthResponse,
  JournalChange,
  JournalEnvelope,
  JournalReplay,
  LifecycleCommand,
  LocationInner,
  LoginCommand,
  LoginResponse,
  LogoutResponse,
  LoserSource,
  MatchCommand,
  MatchHistory,
  MatchPreparation,
  MatchSourcePayload,
  MatchState,
  ModelSource,
  OfflineGrantView,
  OfflinePackage,
  PauseEndCandidate,
  PauseStartCandidate,
  PlayerCreate,
  PlayerUpdate,
  PlayerView,
  PolicyDetails,
  PolicySelectionPayload,
  PolicySelectionSource,
  PreparationPlayer,
  PresenceCommand,
  PresenceView,
  ProcessingStatus,
  RallyCandidate,
  RallyPayload,
  ReasonPayload,
  RecoveryDecision,
  RecoveryDetails,
  RecoveryIntake,
  RecoveryReview,
  RefereeCreate,
  RefereeUpdate,
  RefereeView,
  RefreshCommand,
  RegistrationCommand,
  RegistrationWarning,
  ReleaseExecutionCommand,
  ReplayCandidate,
  ResultConfirmation,
  ResultImpactApply,
  ResultImpactCommand,
  ResultImpactContext,
  ResultImpactPreview,
  ResultRecord,
  ResultReview,
  RevisionDetails,
  RuleProfileView,
  ScheduleApplyCommand,
  ScheduleConflict,
  ScheduleEntryView,
  ScheduleParticipants,
  SchedulePlanCommand,
  SchedulePreview,
  ScopeGrant,
  SequenceDetails,
  SessionView,
  SetupCandidate,
  SetupPayload,
  StandingDecisionCommand,
  StandingDecisionView,
  StandingRefreshCommand,
  StartCandidate,
  SubmitCandidate,
  SubmitPayload,
  TeamCreate,
  TeamRosterPreviewCommand,
  TeamRosterPreviewView,
  TeamRosterUpdate,
  TeamView,
  TimeoutEndCandidate,
  TimeoutStartCandidate,
  TimeoutStartPayload,
  TimerEndPayload,
  TournamentCreate,
  TournamentUpdate,
  TournamentView,
  TransitionDetails,
  UndoCandidate,
  UndoPayload,
  UploadCommand,
  UploadResponse,
  ValidationDetails,
  ValidationError,
  ValidationIssue,
  WinnerSource,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ScheduleEntryView)]),
        () => ListBuilder<ScheduleEntryView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CorrectionView)]),
        () => ListBuilder<CorrectionView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(JsonObject)])]),
        () => ListBuilder<BuiltMap<String, JsonObject>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CourtMoveView)]),
        () => ListBuilder<CourtMoveView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType.nullable(String)]),
        () => MapBuilder<String, String?>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CourtView)]),
        () => ListBuilder<CourtView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BracketMatchView)]),
        () => ListBuilder<BracketMatchView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HandoverView)]),
        () => ListBuilder<HandoverView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BracketView)]),
        () => ListBuilder<BracketView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DivisionView)]),
        () => ListBuilder<DivisionView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RefereeView)]),
        () => ListBuilder<RefereeView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AcceptedReceipt)]),
        () => ListBuilder<AcceptedReceipt>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GroupView)]),
        () => ListBuilder<GroupView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TeamView)]),
        () => ListBuilder<TeamView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DashboardMatch)]),
        () => ListBuilder<DashboardMatch>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BracketMatchDraft)]),
        () => ListBuilder<BracketMatchDraft>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CandidatesInner)]),
        () => ListBuilder<CandidatesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GroupResultSource)]),
        () => ListBuilder<GroupResultSource>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(JsonObject)]),
        () => MapBuilder<String, JsonObject>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(HandoverEvidence)]),
        () => ListBuilder<HandoverEvidence>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(StandingDecisionView)]),
        () => ListBuilder<StandingDecisionView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ForcedHandoverView)]),
        () => ListBuilder<ForcedHandoverView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PreparationPlayer)]),
        () => ListBuilder<PreparationPlayer>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BracketDiagnostic)]),
        () => ListBuilder<BracketDiagnostic>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AssignmentWarning)]),
        () => ListBuilder<AssignmentWarning>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GroupStandingRow)]),
        () => ListBuilder<GroupStandingRow>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RuleProfileView)]),
        () => ListBuilder<RuleProfileView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AssignmentHistoryView)]),
        () => ListBuilder<AssignmentHistoryView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GameScore)]),
        () => ListBuilder<GameScore>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(LocationInner)]),
        () => ListBuilder<LocationInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ScheduleConflict)]),
        () => ListBuilder<ScheduleConflict>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(int)]),
        () => MapBuilder<String, int>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(int)])]),
        () => ListBuilder<BuiltMap<String, int>>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(PlayerView)]),
        () => ListBuilder<PlayerView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(JournalEnvelope)]),
        () => ListBuilder<JournalEnvelope>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AssignmentView)]),
        () => ListBuilder<AssignmentView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GroupPairView)]),
        () => ListBuilder<GroupPairView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ResultRecord)]),
        () => ListBuilder<ResultRecord>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(BracketSourceDependency)]),
        () => ListBuilder<BracketSourceDependency>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TournamentView)]),
        () => ListBuilder<TournamentView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RegistrationWarning)]),
        () => ListBuilder<RegistrationWarning>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ValidationIssue)]),
        () => ListBuilder<ValidationIssue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(JournalChange)]),
        () => ListBuilder<JournalChange>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ScopeGrant)]),
        () => ListBuilder<ScopeGrant>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
        () => MapBuilder<String, JsonObject?>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ValidationError)]),
        () => ListBuilder<ValidationError>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(String)]),
        () => ListBuilder<String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ConfigVersionView)]),
        () => ListBuilder<ConfigVersionView>(),
      )
      ..add(const OneOfSerializer())
      ..add(const AnyOfSerializer())
      ..add(const DateSerializer())
      ..add(Iso8601DateTimeSerializer())
    ).build();

Serializers standardSerializers =
    (serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
