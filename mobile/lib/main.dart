import 'package:flutter/widgets.dart';

import 'app/app.dart';
import 'core/locale/locale_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeController = LocaleController();
  await localeController.restore();
  runApp(PickleRefereeApp(localeController: localeController));
}
