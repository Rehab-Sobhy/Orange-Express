import 'package:Orange_Express/core/networking/api_services/api_service_bill_add.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_bill_pays.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_dashboard.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_notifications.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_settings.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_traders.dart';
import 'package:Orange_Express/core/networking/api_services/api_service_user.dart';
import 'package:Orange_Express/feature/bill_add/data/repos/bill_add_repo.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:Orange_Express/feature/bill_pays/data/repos/bill_pays_repo.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/dashboard/data/repos/dashboard_repo.dart';
import 'package:Orange_Express/feature/dashboard/logic/dashboard_cubit.dart';
import 'package:Orange_Express/feature/login/data/logIn_repo.dart';
import 'package:Orange_Express/feature/login/logic/logIn_cubit.dart';
import 'package:Orange_Express/feature/notifications/data/notify_repo.dart';
import 'package:Orange_Express/feature/notifications/logic/notify_cubit.dart';
import 'package:Orange_Express/feature/settings/data/repos/settings_repo.dart';
import 'package:Orange_Express/feature/settings/logic/cubit/settings_cubit.dart';
import 'package:Orange_Express/feature/traders/data/repos/traders_repo.dart';
import 'package:Orange_Express/feature/traders/logic/cubit/traders_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

import '../../feature/drivers/data/repos/drivers_repo.dart';
import '../../feature/drivers/logic/cubit/drivers_cubit.dart';
import '../networking/api_services/api_service_drivers.dart';
import '../networking/dio_factory.dart';

final getIt = GetIt.instance;

Future<void> getItInit() async {
  // dio and ApiService
  Dio dio = await DioFactory.getDio();
  Get.put<Dio>(dio);
  // Get.put<NetworkController>(NetworkController(), permanent: true);

  getIt.registerLazySingleton<ApiServiceDashboard>(
      () => ApiServiceDashboard(dio));
  getIt.registerLazySingleton<DashboardCubit>(() => DashboardCubit(
        getIt.get<DashboardRepo>(),
      ));
  getIt.registerLazySingleton<DashboardRepo>(
      () => DashboardRepo(getIt.get<ApiServiceDashboard>()));

  getIt.registerLazySingleton<ApiServiceTraders>(() => ApiServiceTraders(dio));
  getIt.registerLazySingleton<TradersCubit>(() => TradersCubit(
        getIt.get<TradersRepo>(),
      ));
  getIt.registerLazySingleton<TradersRepo>(
      () => TradersRepo(getIt.get<ApiServiceTraders>()));

  getIt.registerLazySingleton<ApiServiceDrivers>(() => ApiServiceDrivers(dio));
  getIt.registerLazySingleton<DriversCubit>(() => DriversCubit(
        getIt.get<DriversRepo>(),
      ));
  getIt.registerLazySingleton<DriversRepo>(
      () => DriversRepo(getIt.get<ApiServiceDrivers>()));

  getIt
      .registerLazySingleton<ApiServiceBillPays>(() => ApiServiceBillPays(dio));
  getIt.registerLazySingleton<BillPaysCubit>(() => BillPaysCubit(
        getIt.get<BillPaysRepo>(),
      ));
  getIt.registerLazySingleton<BillPaysRepo>(
      () => BillPaysRepo(getIt.get<ApiServiceBillPays>()));

  getIt.registerLazySingleton<ApiServiceUser>(() => ApiServiceUser(dio));
  getIt.registerLazySingleton<LoginCubit>(() => LoginCubit(
        getIt.get<LogInRepo>(),
      ));
  getIt.registerLazySingleton<LogInRepo>(
      () => LogInRepo(getIt.get<ApiServiceUser>()));

  getIt.registerLazySingleton<ApiServiceBillAdd>(() => ApiServiceBillAdd(dio));
  getIt.registerLazySingleton<BillAddCubit>(() => BillAddCubit(
        getIt.get<BillAddRepo>(),
      ));
  getIt.registerLazySingleton<BillAddRepo>(
      () => BillAddRepo(getIt.get<ApiServiceBillAdd>()));

  getIt
      .registerLazySingleton<ApiServiceSettings>(() => ApiServiceSettings(dio));
  getIt.registerLazySingleton<SettingsCubit>(() => SettingsCubit(
        getIt.get<SettingssRepo>(),
      ));
  getIt.registerLazySingleton<SettingssRepo>(
      () => SettingssRepo(getIt.get<ApiServiceSettings>()));

  getIt.registerLazySingleton<ApiServiceNotifications>(
      () => ApiServiceNotifications(dio));
  getIt.registerLazySingleton<NotifyCubit>(() => NotifyCubit(
        getIt.get<NotifyRepo>(),
      ));
  getIt.registerLazySingleton<NotifyRepo>(
      () => NotifyRepo(getIt.get<ApiServiceNotifications>()));
  // getIt.registerLazySingleton<Dio>(() => dio);
  // getIt.registerLazySingleton<ApiServiceUser>(() => ApiServiceUser(dio));
  // getIt.registerLazySingleton<ApiServiceItems>(() => ApiServiceItems(dio));
  // getIt.registerLazySingleton<ApiServiceCustomers>(() => ApiServiceCustomers(dio));

  // login repo
  /*
  getIt.registerLazySingleton<LoginRepo>(
      () => LoginRepo(getIt.get<ApiServiceUser>()));
  getIt.registerLazySingleton<LoginCubit>(() =>
      LoginCubit(getIt.get<LoginRepo>(), getIt.get<RepresentativeRepo>()));
  getIt.registerLazySingleton<RepresentativeRepo>(
      () => RepresentativeRepo(getIt.get<ApiServiceUser>()));
*/
}
