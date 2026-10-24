import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const String appTitle = 'Pickle Referee';

class PickleRefereeApp extends StatelessWidget {
  const PickleRefereeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      locale: const Locale('vi'),
      supportedLocales: const <Locale>[Locale('vi'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const Scaffold(body: Center(child: Text(appTitle))),
    );
  }
}
