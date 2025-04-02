import 'package:Orange_Express/feature/dashboard/data/repos/dashboard_repo.dart';
import 'package:Orange_Express/feature/dashboard/logic/dashboard_cubit.dart';
import 'package:Orange_Express/feature/login/data/logIn_repo.dart';
import 'package:Orange_Express/orange_express_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:window_manager/window_manager.dart';
import 'core/Debendncy injection/debendncy_injection.dart';
import 'core/Routing/app_router.dart';
import 'feature/login/logic/cubit/logIn_cubit.dart';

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
    MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
            create: (context) => LoginCubit(
                  getIt.get<LogInRepo>(),
                )),
        BlocProvider<DashboardCubit>(
            create: (context) => DashboardCubit(
                  getIt.get<DashboardRepo>(),
                )),
      ],
      child: OrangeExpressApp(
        appRouter: AppRouter(),
      ),
    ),
  );
}
