import 'package:flutter/material.dart';

import '../Theming/styles.dart';

class MainClass {
  static int currProductId = 0;
  static String? troubleshootHeader = '';
  static String? currUserToken =
      '8|Pa8W6amDhbTQcaQUW8nDlSZOj4He5wVi0medFO2Z8874279b';
  static String currCategory = '';
  static bool fromCategories = false;

  static List<dynamic> currItemImages = [];

  static int currPageIndex = 0;

  static var pageController = PageController();

  static String fontFamily = 'DIN Next LT Arabic';

  static var currYear = DateTime.now().year;

  static var currMonth = DateTime.now().month;

  static String currWeek = 'الأول';

  static var traderPageIndex = 0;

  static var driverPageIndex = 0;

  static String currency = 'درهم';

  //static String defaultImageLink = 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png';

  static void showMessage(BuildContext context, String s, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: color,
      content: Text(
        s,
        style: TextStyles.titleMediumDark(context),
      ),
      duration: Duration(seconds: 1),
    ));
  }
}
