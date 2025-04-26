import 'package:Orange_Express/feature/bill_add/data/repos/bill_add_repo.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:Orange_Express/feature/bill_pays/data/repos/bill_pays_repo.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/dashboard/data/repos/dashboard_repo.dart';
import 'package:Orange_Express/feature/dashboard/logic/dashboard_cubit.dart';
import 'package:Orange_Express/feature/drivers/data/repos/drivers_repo.dart';
import 'package:Orange_Express/feature/drivers/logic/cubit/drivers_cubit.dart';
import 'package:Orange_Express/feature/login/data/logIn_repo.dart';
import 'package:Orange_Express/feature/notifications/data/notify_repo.dart';
import 'package:Orange_Express/feature/notifications/logic/notify_cubit.dart';
import 'package:Orange_Express/feature/settings/data/repos/settings_repo.dart';
import 'package:Orange_Express/feature/settings/logic/cubit/settings_cubit.dart';
import 'package:Orange_Express/feature/traders/data/repos/traders_repo.dart';
import 'package:Orange_Express/feature/traders/logic/cubit/traders_cubit.dart';
import 'package:Orange_Express/orange_express_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:window_manager/window_manager.dart';
import 'core/Debendncy injection/debendncy_injection.dart';
import 'core/Routing/app_router.dart';
import 'core/helpers/main_class.dart';
import 'feature/login/logic/logIn_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await getItInit();
  //await EasyLocalization.ensureInitialized();
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = WindowOptions(
    size: const Size(1366, 1024),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: MainClass.isNoneBorder,
    titleBarStyle:
        (MainClass.isNoneBorder) ? TitleBarStyle.hidden : TitleBarStyle.normal,
    windowButtonVisibility: !MainClass.isNoneBorder,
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
        BlocProvider(
            create: (context) => TradersCubit(getIt.get<TradersRepo>())),
        BlocProvider(
            create: (context) => DriversCubit(getIt.get<DriversRepo>())),
        BlocProvider(
            create: (context) => BillPaysCubit(getIt.get<BillPaysRepo>())),
        BlocProvider(
            create: (context) => BillAddCubit(getIt.get<BillAddRepo>())),
        BlocProvider(
            create: (context) => SettingsCubit(getIt.get<SettingssRepo>())),
        BlocProvider(create: (context) => NotifyCubit(getIt.get<NotifyRepo>())),
      ],
      child: OrangeExpressApp(
        appRouter: AppRouter(),
      ),
    ),
  );
}
