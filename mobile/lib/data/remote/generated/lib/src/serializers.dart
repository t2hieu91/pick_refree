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
import 'package:pickle_referee_api/src/model/api_error.dart';
import 'package:pickle_referee_api/src/model/api_error_details.dart';
import 'package:pickle_referee_api/src/model/candidates_inner.dart';
import 'package:pickle_referee_api/src/model/command.dart';
import 'package:pickle_referee_api/src/model/config_apply_command.dart';
import 'package:pickle_referee_api/src/model/config_preview_command.dart';
import 'package:pickle_referee_api/src/model/config_preview_view.dart';
import 'package:pickle_referee_api/src/model/config_version_view.dart';
import 'package:pickle_referee_api/src/model/correction_candidate.dart';
import 'package:pickle_referee_api/src/model/correction_payload.dart';
import 'package:pickle_referee_api/src/model/court_create.dart';
import 'package:pickle_referee_api/src/model/court_metadata_view.dart';
import 'package:pickle_referee_api/src/model/court_update.dart';
import 'package:pickle_referee_api/src/model/court_view.dart';
import 'package:pickle_referee_api/src/model/division_create.dart';
import 'package:pickle_referee_api/src/model/division_update.dart';
import 'package:pickle_referee_api/src/model/division_view.dart';
import 'package:pickle_referee_api/src/model/end_change_candidate.dart';
import 'package:pickle_referee_api/src/model/end_change_payload.dart';
import 'package:pickle_referee_api/src/model/error_code.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:pickle_referee_api/src/model/game_setup.dart';
import 'package:pickle_referee_api/src/model/health_response.dart';
import 'package:pickle_referee_api/src/model/lifecycle_command.dart';
import 'package:pickle_referee_api/src/model/login_command.dart';
import 'package:pickle_referee_api/src/model/login_response.dart';
import 'package:pickle_referee_api/src/model/logout_response.dart';
import 'package:pickle_referee_api/src/model/match_state.dart';
import 'package:pickle_referee_api/src/model/pause_end_candidate.dart';
import 'package:pickle_referee_api/src/model/pause_start_candidate.dart';
import 'package:pickle_referee_api/src/model/policy_details.dart';
import 'package:pickle_referee_api/src/model/processing_status.dart';
import 'package:pickle_referee_api/src/model/rally_candidate.dart';
import 'package:pickle_referee_api/src/model/rally_payload.dart';
import 'package:pickle_referee_api/src/model/reason_payload.dart';
import 'package:pickle_referee_api/src/model/recovery_details.dart';
import 'package:pickle_referee_api/src/model/refresh_command.dart';
import 'package:pickle_referee_api/src/model/replay_candidate.dart';
import 'package:pickle_referee_api/src/model/revision_details.dart';
import 'package:pickle_referee_api/src/model/rule_profile_view.dart';
import 'package:pickle_referee_api/src/model/scope_grant.dart';
import 'package:pickle_referee_api/src/model/sequence_details.dart';
import 'package:pickle_referee_api/src/model/session_view.dart';
import 'package:pickle_referee_api/src/model/setup_candidate.dart';
import 'package:pickle_referee_api/src/model/setup_payload.dart';
import 'package:pickle_referee_api/src/model/start_candidate.dart';
import 'package:pickle_referee_api/src/model/submit_candidate.dart';
import 'package:pickle_referee_api/src/model/submit_payload.dart';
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
import 'package:pickle_referee_api/src/model/validation_issue.dart';

part 'serializers.g.dart';

@SerializersFor([
  AcceptedReceipt,
  ApiError,
  ApiErrorDetails,
  CandidatesInner,
  Command,
  ConfigApplyCommand,
  ConfigPreviewCommand,
  ConfigPreviewView,
  ConfigVersionView,
  CorrectionCandidate,
  CorrectionPayload,
  CourtCreate,
  CourtMetadataView,
  CourtUpdate,
  CourtView,
  DivisionCreate,
  DivisionUpdate,
  DivisionView,
  EndChangeCandidate,
  EndChangePayload,
  ErrorCode,
  ExecutionHead,
  GameScore,
  GameSetup,
  HealthResponse,
  LifecycleCommand,
  LoginCommand,
  LoginResponse,
  LogoutResponse,
  MatchState,
  PauseEndCandidate,
  PauseStartCandidate,
  PolicyDetails,
  ProcessingStatus,
  RallyCandidate,
  RallyPayload,
  ReasonPayload,
  RecoveryDetails,
  RefreshCommand,
  ReplayCandidate,
  RevisionDetails,
  RuleProfileView,
  ScopeGrant,
  SequenceDetails,
  SessionView,
  SetupCandidate,
  SetupPayload,
  StartCandidate,
  SubmitCandidate,
  SubmitPayload,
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
  ValidationIssue,
])
Serializers serializers = (_$serializers.toBuilder()
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(DivisionView)]),
        () => ListBuilder<DivisionView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltMap, [FullType(String), FullType(String)]),
        () => MapBuilder<String, String>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(GameScore)]),
        () => ListBuilder<GameScore>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ValidationIssue)]),
        () => ListBuilder<ValidationIssue>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(AcceptedReceipt)]),
        () => ListBuilder<AcceptedReceipt>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(ScopeGrant)]),
        () => ListBuilder<ScopeGrant>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(TournamentView)]),
        () => ListBuilder<TournamentView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(RuleProfileView)]),
        () => ListBuilder<RuleProfileView>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CandidatesInner)]),
        () => ListBuilder<CandidatesInner>(),
      )
      ..addBuilderFactory(
        const FullType(BuiltList, [FullType(CourtView)]),
        () => ListBuilder<CourtView>(),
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
