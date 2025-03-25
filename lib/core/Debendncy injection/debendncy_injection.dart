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
