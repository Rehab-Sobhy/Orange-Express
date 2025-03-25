import 'package:flutter/material.dart';

import '../helpers/main_class.dart';

class ApiConstants {
  static String apiBaseUrl = "https://guide-me.free-forexsignal.com/";
  //static const String apiBaseUrlApi = "http://127.0.0.1:8000/";
  static String apiUserLogin = "api/login";
  static String apiUserRegister = "api/register";
  static String apiUserLogout = "api/logout";
  static String apiUserDelete = "api/DeleteUser";

  static String apiUserSuggestions = "api/suggestions";

  static String apiUserGetLanguages = "api/GetLanguages";

  static String apiUserGetProfile = "api/GetProfileUser";
  static String apiUserUpdateProfile = "api/UpdateProfileUser";
  static String apiUserDeleteImage = "api/deletelmageUser";
  static String apiUserUpdateImage = "api/updatelmageUser";
  static String apiUserSaveTimezoon = "api/save-timezoon-to-user";
  static String apiUserToggleNotifications = "api/notifications-toggle-User";
  static String apiUserNotifications = "api/notificationsUser";
  static String apiUserNotificationsMarkAsRead =
      "api/notifications-User-mark-as-read";
  static String apiUserInterestsGet = "api/getuserinterests";
  static String apiUserInterestsUpdate = "api/save-interests";

  static String apiItemsGetCategory = "api/getcategory";
  static String apiItemsGetAll = "api/products";
  static String apiItemsSearch = "api/products/search";
  static String apiItemsGetLiked = "api/liked-products";
  static String apiItemsGetNotLiked = "api/products/excluding-liked";
  static String apiItemImages = "${apiBaseUrl}storage/product/";
  static String apiUserImages = "${apiBaseUrl}storage/profile_images/";

  static String apiItemsGetBycategory = 'api/products?category=';

  static String apiItemsGetById = "api/products/";
  static String apiItemsAddLike =
      "api/products/${MainClass.currProductId}/like";
  static String apiItemsGetManual = "api/manuals/${MainClass.currProductId}";
  static String apiItemsGetProblem = "api/problems/${MainClass.currProductId}";
  static String apiItemsAddProblem =
      "api/products/${MainClass.currProductId}/problems";

  static String langStr = "en";

  static Locale lang(String lang) {
    switch (lang) {
      case 'ar':
        return Locale('ar', 'EG');
      case 'fr':
        return Locale('fr', 'FR');
      case 'de':
        return Locale('de', 'DE');
      default:
        return Locale('en', 'US');
    }
  }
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
