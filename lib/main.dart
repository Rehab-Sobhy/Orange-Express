import 'package:Orange_Express/orange_express_app.dart';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'core/Debendncy injection/debendncy_injection.dart';
import 'core/Routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await getItInit();
  //await EasyLocalization.ensureInitialized();
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(1366, 1024),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
    windowButtonVisibility: false,
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(
    OrangeExpressApp(
      appRouter: AppRouter(),
    ),
  );
}
