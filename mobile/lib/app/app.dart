import 'package:flutter/material.dart';

import '../core/locale/locale_controller.dart';
import '../l10n/generated/app_localizations.dart';
import '../features/preparation/preparation_screen.dart';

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
        home: PreparationScreen(localeController: localeController),
      ),
    );
  }
}
