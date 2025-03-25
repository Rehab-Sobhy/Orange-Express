import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class NetworkController extends GetxController {
  static Future<bool> checkNetwork() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    return (connectivityResult[0] == ConnectivityResult.ethernet ||
        connectivityResult[0] == ConnectivityResult.wifi);
  }
}
