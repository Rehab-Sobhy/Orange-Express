class ApiConstants {
  //static const String apiBaseUrlApi = "http://127.0.0.1:8000/";

  static const String orangeexpress_BaseUrl = "https://orangeexpress.site/";
  static const String apiUserLogin = "api/login";
  static const String apiHomeDate = "api/home?date";
  static const String apiGetTradres = "api/vendors";
  static const String apiGetDrivers = "api/drivers";
  static const String apiGetBillPays = "api/invoices";
  static const String apiSaveTrader = "api/vendors";
  static const String apiDrivers = "api/drivers";
  static const String apiAddBillPay = "api/invoices";
  static const String apiBillStatusUpdate = "api/invoices/update-status";
  static const String apiSettings = "api/settings";
  static const String apiSettingsUpdate = "api/settings/1/updatee";
  static const String apiGetNotifications = "api/notifications";
  static const String apiNotificationsIsRead = "api/notifications/is-read";
  static const String apiGetDriverBills = "api/driver/invoice";
  static const String apiFinishMultiBills = "api/invoices/is_finished";
}

class ApiErrors {
  static const String badRequestError = "badRequestError";
  static const String noContent = "noContent";
  static const String forbiddenError = "forbiddenError";
  static const String unauthorizedError = "unauthorizedError";
  static const String notFoundError = "notFoundError";
  static const String conflictError = "conflictError";
  static const String internalServerError = "internalServerError";
  static const String unknownError = "unknownError";
  static const String timeoutError = "timeoutError";
  static const String defaultError = "defaultError";
  static const String cacheError = "cacheError";
  static const String noInternetError = "noInternetError";
  static const String loadingMessage = "loading_message";
  static const String retryAgainMessage = "retry_again_message";
  static const String ok = "Ok";
}

class imageLinks {
  static List<String> orangeexpress_Login_LogoLink = [
    "assets/images/login_logo.png"
  ];
  static List<String> orangeexpress_App_LogoLink = ["assets/svgs/app_logo.svg"];
}
