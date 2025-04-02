import 'package:Orange_Express/core/networking/api_services/api_service_dashboard.dart';
import 'package:Orange_Express/feature/dashboard/data/repos/dashboard_repo.dart';
import 'package:Orange_Express/feature/dashboard/logic/dashboard_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';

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
