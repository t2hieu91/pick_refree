import 'dart:async';

import 'package:flutter/material.dart';

import '../../application/mobile_session.dart';
import '../../application/preparation_store.dart';
import '../../core/locale/locale_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../scoring/scoring_engine.dart';
import '../scoring/scoring_screen.dart';
import 'normal_handover.dart';

class PreparationScreen extends StatefulWidget {
  const PreparationScreen({super.key, required this.localeController});
  final LocaleController localeController;
  @override
  State<PreparationScreen> createState() => _PreparationScreenState();
}

class _PreparationScreenState extends State<PreparationScreen>
    with WidgetsBindingObserver {
  final session = MobileSession();
  final address = TextEditingController(text: 'http://10.0.2.2:8000');
  final username = TextEditingController();
  final password = TextEditingController();
  PreparationStore? store;
  List<JsonMap> matches = [];
  List<JsonMap> incoming = [];
  String? selected, error, notice;
  bool busy = true, flip = false;
  AppLocalizations get s => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(
      run(() async {
        await session.restore();
        if (session.view != null) {
          address.text = session.origin!.origin;
          await openStore();
        }
      }),
    );
  }

  Future<void> openStore() async {
    store = await PreparationStore.open(session);
    matches = await store!.list();
    incoming = await store!.incomingHandovers();
    store!.onProgress = () {
      if (mounted) setState(() {});
    };
    await store!.resumeWorkers();
  }

  Future<void> run(Future<void> Function() work) async {
    if (mounted)
      setState(() {
        busy = true;
        error = null;
        notice = null;
      });
    try {
      await work();
      if (store != null) {
        matches = await store!.list();
        incoming = await store!.incomingHandovers();
      }
    } catch (e) {
      error = e is MobileApiFailure
          ? e.code
          : e is ScoringError
          ? e.code
          : 'OPERATION_FAILED';
    } finally {
      if (mounted)
        setState(() {
          busy = false;
        });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (store != null) store!.onProgress = null;
    unawaited(store?.close() ?? Future<void>.value());
    address.dispose();
    username.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (store == null) return;
    if (state == AppLifecycleState.resumed) {
      unawaited(run(() => store!.resumeWorkers()));
    } else {
      unawaited(store!.pauseWorkers());
    }
  }

  Future<void> change(JsonMap values) async {
    final current = await store!.cached(selected!);
    await store!.save(selected!, {
      'choices': {
        ...?(current?['choices'] as Map?),
        if (!values.containsKey('preview_confirmed'))
          'preview_confirmed': false,
        ...values,
      },
    });
  }

  Widget action(String label, Future<void> Function() work) => Padding(
    padding: const EdgeInsets.only(right: 8, bottom: 8),
    child: FilledButton(
      onPressed: busy ? null : () => unawaited(run(work)),
      child: Text(label),
    ),
  );

  String errorText(String code) => switch (code) {
    'AUTH_REQUIRED' => s.prepAuthRequired,
    'OWNERSHIP_REVOKED' => s.prepGrantInvalid,
    'MATCH_NOT_OFFLINE_READY' => s.prepIncomplete,
    'PENDING_COMMAND' => s.prepPending,
    'REVISION_CONFLICT' => s.prepRevisionConflict,
    'FORBIDDEN' => s.prepForbidden,
    'INVALID_SETUP' => s.prepInvalidSetup,
    'SECURE_STORAGE_FAILED' => s.prepStorageError,
    _ => s.prepFailure,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(s.prepTitle),
        actions: [
          DropdownButton<String>(
            value: widget.localeController.languageCode,
            items: [
              DropdownMenuItem(value: 'vi', child: Text(s.languageVietnamese)),
              DropdownMenuItem(value: 'en', child: Text(s.languageEnglish)),
            ],
            onChanged: (v) {
              if (v != null) unawaited(widget.localeController.select(v));
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (busy) const LinearProgressIndicator(),
            if (widget.localeController.notSaved) Text(s.languageNotSaved),
            if (error != null)
              Semantics(
                liveRegion: true,
                child: Text(
                  '${errorText(error!)} ($error)',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (notice != null)
              Semantics(liveRegion: true, child: Text(notice!)),
            if (session.view == null) ...[
              TextField(
                controller: address,
                enabled: !busy,
                decoration: InputDecoration(labelText: s.prepServer),
                keyboardType: TextInputType.url,
              ),
              TextField(
                controller: username,
                enabled: !busy,
                decoration: InputDecoration(labelText: s.prepUsername),
                autocorrect: false,
              ),
              TextField(
                controller: password,
                enabled: !busy,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
                decoration: InputDecoration(labelText: s.prepPassword),
                onSubmitted: (_) => busy ? null : unawaited(run(login)),
              ),
              const SizedBox(height: 12),
              action(s.prepLogin, login),
            ] else ...[
              Text('${session.origin!.origin} · ${session.actorId}'),
              Text(s.prepSessionNote),
              Wrap(
                children: [
                  action(s.prepReload, () async {
                    await store!.refreshAssignments();
                    notice = s.prepReloaded;
                  }),
                  action(s.prepLogout, () async {
                    final confirmed = await confirm(s.prepLogoutWarning);
                    if (!confirmed) return;
                    await store!.pauseWorkers();
                    await session.logout();
                    await store!.close();
                    store = null;
                    matches = [];
                    incoming = [];
                    selected = null;
                  }),
                  action(s.prepForget, () async {
                    if (!await confirm(s.prepForgetWarning)) return;
                    await store!.pauseWorkers();
                    await session.forgetCredentials();
                    await store!.close();
                    store = null;
                    matches = [];
                    incoming = [];
                    selected = null;
                  }),
                ],
              ),
              if (matches.isEmpty) Text(s.prepEmpty),
              if (incoming.isNotEmpty) ...[
                Text(s.handoverIncoming),
                ...incoming.map(
                  (request) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${request['division_name']} · ${request['court_name'] ?? s.prepUnspecified}',
                          ),
                          Text(
                            '${request['owner_referee_name']} → ${request['target_referee_name']}',
                          ),
                          Text(
                            '${handoverStatus(s, request['status'])} · ${request['score_call'] ?? '—'}',
                          ),
                          Text(request['reason'] as String),
                          if ((request['status'] == 'PREPARED' &&
                                  request['stale'] != true) ||
                              request['local_pending_accept'] == true)
                            action(s.handoverAccept, () async {
                              if (!await confirm(
                                request['handover_kind'] == 'FORCED'
                                    ? s.forcedRecipientConsent
                                    : s.handoverRecipientConsent,
                              ))
                                return;
                              await store!.acceptHandover(request);
                              selected = request['match_id'] as String;
                            }),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
              if (selected == null)
                ...matches.map((m) {
                  final a = object(m['assignment']);
                  final p = m['presentation'] == null
                      ? null
                      : object(m['presentation']);
                  return Card(
                    child: ListTile(
                      title: Text(
                        p == null
                            ? a['match_id'] as String
                            : '${p['tournament_name']} · ${p['division_name']}',
                      ),
                      subtitle: Text(
                        '${a['status']} · ${p?['court_name'] ?? s.prepUnspecified}',
                      ),
                      trailing: Text(
                        m['package'] == null
                            ? s.prepNotDownloaded
                            : s.prepDownloaded,
                      ),
                      onTap: busy
                          ? null
                          : () => setState(() {
                              selected = a['match_id'] as String;
                              flip = false;
                            }),
                    ),
                  );
                }),
              if (selected != null) ...detail(),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> login() async {
    final secret = password.text;
    password.clear();
    await session.login(address.text, username.text, secret);
    await openStore();
    await store!.refreshAssignments();
  }

  Future<bool> confirm(String message) async =>
      await showDialog<bool>(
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

  List<Widget> detail() {
    final rows = matches
        .where((m) => object(m['assignment'])['match_id'] == selected)
        .toList();
    if (rows.isEmpty) return [Text(s.prepEmpty)];
    final c = rows.single, a = object(c['assignment']);
    final p = c['package'] == null ? null : object(c['package']);
    final source = p == null ? null : store!.source(p);
    final presentation = source?['presentation'] ?? c['presentation'];
    final info = presentation == null ? null : object(presentation);
    final currentState = c['local_state'] ?? p?['full_state'];
    final lifecycle = currentState == null
        ? (info?['lifecycle'])
        : object(object(currentState)['execution'])['lifecycle'];
    final choices = c['choices'] == null
        ? <String, Object?>{}
        : object(c['choices']);
    final playersA = info == null
        ? <JsonMap>[]
        : (info['players_a'] as List).map(object).toList();
    final playersB = info == null
        ? <JsonMap>[]
        : (info['players_b'] as List).map(object).toList();
    String name(String id) =>
        [...playersA, ...playersB]
            .where((p) => p['id'] == id)
            .map((p) => p['short_name'] ?? p['display_name'])
            .firstOrNull
            ?.toString() ??
        id;
    final widgets = <Widget>[
      TextButton(
        onPressed: busy ? null : () => setState(() => selected = null),
        child: Text(s.prepBack),
      ),
      SelectableText('${s.prepMatch}: $selected'),
      if (info != null) ...[
        Text(
          '${info['tournament_name']} · ${info['division_name']}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(
          '${s.prepCourt}: ${info['court_name'] ?? s.prepUnspecified} · ${s.prepRound}: ${info['round_name'] ?? s.prepUnspecified}',
        ),
        Text('${s.prepPlanned}: ${info['planned_start'] ?? s.prepUnspecified}'),
        Text(
          '${s.prepRules}: ${info['rule_profile_id'] ?? s.prepUnspecified} · ${info['ruleset_version'] ?? s.prepUnspecified}',
        ),
        Text(
          '${c['local_state'] == null ? s.prepState : s.prepLocalState}: $lifecycle · ${a['status']}',
        ),
        Text(
          '${s.prepTeamA}: ${playersA.map((p) => p['display_name']).join(' / ')}',
        ),
        Text(
          '${s.prepTeamB}: ${playersB.map((p) => p['display_name']).join(' / ')}',
        ),
      ],
      Wrap(
        children: [
          if (a['status'] == 'WAITING')
            action(s.prepAccept, () => store!.accept(selected!)),
          if ({'ACCEPTED', 'IN_PROGRESS'}.contains(a['status']))
            action(
              p == null ? s.prepDownload : s.prepCheckPackage,
              () => store!.checkout(selected!),
            ),
        ],
      ),
    ];
    if (p == null) {
      widgets.add(Text(s.prepNotDownloaded));
      return widgets;
    }
    final grant = object(p['grant']);
    widgets.add(
      Text(
        '${s.prepPermission}: ${grant['capability']} · ${s.prepExpires}: ${grant['expires_at']}',
      ),
    );
    widgets.add(Text(s.prepOfflineNote));
    final progress = store!.progress[selected];
    if (progress != null)
      widgets.add(
        Text(
          '${s.prepSync}: ${progress.status}${progress.code == null ? '' : ' · ${errorText(progress.code!)} (${progress.code})'}',
        ),
      );
    if (c['initial_request'] != null) {
      widgets.add(Text(s.prepSavedPending));
      widgets.add(
        action(s.prepSync, () async {
          final progress = await store!.synchronize(selected!);
          notice = '${s.prepSync}: ${progress.status}';
        }),
      );
      return widgets;
    }
    if (p['full_state'] != null) {
      if (lifecycle == 'IN_PROGRESS' || lifecycle == 'FINISHED') {
        widgets.add(
          action(s.scoreOpen, () async {
            await Navigator.of(context).push<void>(
              MaterialPageRoute(
                builder: (context) => ScoringScreen(
                  store: store!,
                  matchId: selected!,
                  localeController: widget.localeController,
                ),
              ),
            );
          }),
        );
      }
      widgets.add(
        Text(lifecycle == 'IN_PROGRESS' ? s.prepStarted : s.prepSetupAccepted),
      );
      if (c['handover_block'] is Map &&
          object(c['handover_block'])['status'] != 'CANCELLED') {
        widgets.add(Text(s.handoverBlocked));
      }
      if (grant['capability'] == 'EXECUTE_MATCH' && lifecycle != 'FINISHED') {
        widgets.add(
          action(
            s.handoverAndCorrectionTitle,
            () => showNormalHandover(context, store!, selected!),
          ),
        );
      }
      widgets.add(
        action(s.prepInspectLocal, () async {
          final restored = await store!.restoreState(selected!);
          notice =
              '${s.prepLocalState}: ${object(object(restored['state'])['execution'])['lifecycle']} · ${s.prepPendingCount}: ${(restored['active_pending'] as List).length}';
        }),
      );
      if (grant['capability'] == 'SETUP_ONLY')
        widgets.add(
          action(s.prepAcquire, () async {
            if (await confirm(s.prepAcquireConfirm))
              await store!.acquire(selected!);
          }),
        );
      if (grant['capability'] == 'EXECUTE_MATCH' && lifecycle == 'NOT_STARTED')
        widgets.add(
          action(s.prepStart, () async {
            if (!await confirm(s.prepStartConfirm)) return;
            await store!.start(selected!);
            notice = s.prepStarted;
          }),
        );
      widgets.add(
        action(s.prepSync, () async {
          final progress = await store!.synchronize(selected!);
          notice = '${s.prepSync}: ${progress.status}';
        }),
      );
      return widgets;
    }
    if (info == null || playersA.length != 2 || playersB.length != 2) {
      widgets.add(Text(s.prepIncomplete));
      return widgets;
    }
    final aId = info['team_a_id'] as String, bId = info['team_b_id'] as String;
    Widget pick(String key, String label, Map<String, String> items) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: DropdownButtonFormField<String>(
        key: ValueKey('$selected-$key-${choices[key]}'),
        initialValue: choices[key] as String?,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: items.entries
            .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
            .toList(),
        onChanged: busy ? null : (v) => unawaited(run(() => change({key: v}))),
      ),
    );
    widgets.add(
      CheckboxListTile(
        value: choices['match_confirmed'] == true,
        title: Text(s.prepConfirmMatch),
        onChanged: busy
            ? null
            : (v) => unawaited(run(() => change({'match_confirmed': v}))),
      ),
    );
    for (final player in [...playersA, ...playersB]) {
      final key = 'present_${player['id']}';
      widgets.add(
        CheckboxListTile(
          value: choices[key] == true,
          title: Text('${s.prepPresent}: ${player['display_name']}'),
          onChanged: busy
              ? null
              : (v) => unawaited(run(() => change({key: v}))),
        ),
      );
    }
    widgets.addAll([
      pick('toss_winner', s.prepTossWinner, {
        aId: s.prepTeamA,
        bId: s.prepTeamB,
      }),
      pick('toss_choice', s.prepTossChoice, {
        'SERVE': s.prepServe,
        'RECEIVE': s.prepReceive,
        'END_A': s.prepEndA,
        'END_B': s.prepEndB,
        'DEFER': s.prepDefer,
      }),
      pick('starting_server_a', s.prepStartingA, {
        for (final p in playersA)
          p['id'] as String: p['display_name'] as String,
      }),
      pick('starting_server_b', s.prepStartingB, {
        for (final p in playersB)
          p['id'] as String: p['display_name'] as String,
      }),
      pick('first_serving_team_id', s.prepFirstServe, {
        aId: s.prepTeamA,
        bId: s.prepTeamB,
      }),
      pick('team_a_end', s.prepTeamAEnd, {
        'END_A': s.prepEndA,
        'END_B': s.prepEndB,
      }),
    ]);
    final complete = [
      'starting_server_a',
      'starting_server_b',
      'first_serving_team_id',
      'team_a_end',
    ].every((key) => choices[key] != null);
    JsonMap? setup;
    if (complete) {
      setup = {
        'game_number': 1,
        for (final key in [
          'starting_server_a',
          'starting_server_b',
          'first_serving_team_id',
          'team_a_end',
        ])
          key: choices[key],
      };
      final preview = store!.engine(p).ready(setup).toJson();
      final positions = object(preview['positions']),
          execution = object(preview['execution']);
      widgets.add(
        Text(
          '${s.prepPreview}: ${preview['score_call']}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      );
      widgets.add(Text(s.prepPositionNote));
      widgets.add(
        TextButton(
          onPressed: () => setState(() => flip = !flip),
          child: Text(s.prepFlip),
        ),
      );
      Widget team(bool teamA) {
        final side = teamA ? 'a' : 'b';
        return Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    '${teamA ? s.prepTeamA : s.prepTeamB} · ${teamA ? choices['team_a_end'] : (choices['team_a_end'] == 'END_A' ? 'END_B' : 'END_A')}',
                  ),
                  for (final cell in ['left', 'right'])
                    Builder(
                      builder: (context) {
                        final id = positions['team_${side}_$cell'] as String;
                        final server = execution['server_player_id'] == id,
                            receiver = execution['receiver_player_id'] == id;
                        return ListTile(
                          title: Text(name(id)),
                          subtitle: Text(
                            '${cell == 'left' ? s.prepLeft : s.prepRight} · ${server
                                ? s.prepServerPlayer
                                : receiver
                                ? s.prepReceiverPlayer
                                : ''}',
                          ),
                          leading: Icon(
                            server
                                ? Icons.sports_tennis
                                : receiver
                                ? Icons.gps_fixed
                                : Icons.person,
                          ),
                          tileColor: server
                              ? Colors.green.withValues(alpha: .15)
                              : receiver
                              ? Colors.amber.withValues(alpha: .15)
                              : null,
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        );
      }

      final aFirst = (choices['team_a_end'] == 'END_A') != flip;
      widgets.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            team(aFirst),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.drag_handle),
            ),
            team(!aFirst),
          ],
        ),
      );
      widgets.add(
        CheckboxListTile(
          value: choices['preview_confirmed'] == true,
          title: Text(s.prepConfirmPreview),
          onChanged: busy
              ? null
              : (v) => unawaited(run(() => change({'preview_confirmed': v}))),
        ),
      );
    }
    widgets.add(
      action(s.prepSaveSetup, () async {
        if (setup == null ||
            choices['match_confirmed'] != true ||
            choices['preview_confirmed'] != true ||
            [
              ...playersA,
              ...playersB,
            ].any((p) => choices['present_${p['id']}'] != true) ||
            choices['toss_winner'] == null ||
            choices['toss_choice'] == null)
          throw const MobileApiFailure('INVALID_SETUP');
        final winner = choices['toss_winner'],
            choice = choices['toss_choice'],
            first = choices['first_serving_team_id'];
        final winnerEnd = winner == aId
            ? choices['team_a_end']
            : (choices['team_a_end'] == 'END_A' ? 'END_B' : 'END_A');
        if ((choice == 'SERVE' && first != winner) ||
            (choice == 'RECEIVE' && first == winner) ||
            ({'END_A', 'END_B'}.contains(choice) && winnerEnd != choice))
          throw const MobileApiFailure('INVALID_SETUP');
        await store!.saveSetup(selected!, setup, choices);
        notice = s.prepSavedPending;
      }),
    );
    return widgets;
  }
}
