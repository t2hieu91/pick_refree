import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';

import 'app/app.dart';
import 'core/locale/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  final localeController = LocaleController();
  await localeController.restore();
  runApp(PickleRefereeApp(localeController: localeController));
}
