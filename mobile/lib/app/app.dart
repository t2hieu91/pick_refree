import 'package:flutter/material.dart';

import '../core/locale/locale_controller.dart';
import '../l10n/generated/app_localizations.dart';

class PickleRefereeApp extends StatelessWidget {
  const PickleRefereeApp({super.key, required this.localeController});

  final LocaleController localeController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: localeController,
      builder: (context, child) => MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        debugShowCheckedModeBanner: false,
        locale: Locale(localeController.languageCode),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: _Home(localeController: localeController),
      ),
    );
  }
}

class _Home extends StatelessWidget {
  const _Home({required this.localeController});
  final LocaleController localeController;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.appTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.appDescription),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Text(strings.languageLabel)),
                  const SizedBox(width: 16),
                  DropdownButton<String>(
                    value: localeController.languageCode,
                    items: [
                      DropdownMenuItem(
                        value: 'vi',
                        child: Text(strings.languageVietnamese),
                      ),
                      DropdownMenuItem(
                        value: 'en',
                        child: Text(strings.languageEnglish),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        // Storage failures are reflected by the controller's localized notice.
                        localeController.select(value);
                      }
                    },
                  ),
                ],
              ),
              if (localeController.notSaved) ...[
                const SizedBox(height: 16),
                Text(strings.languageNotSaved),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
