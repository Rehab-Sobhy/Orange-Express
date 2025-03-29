import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../Theming/colors.dart';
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

  static int traderPageIndex = 0;

  static int driverPageIndex = 0;

  static String currency = 'درهم';

  static int billpaysPageIndex = 0;

  //static String defaultImageLink = 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png';

  static void showMessageSnack(
      BuildContext context, String s, Color backgroundColor, Color textColor) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: backgroundColor,
      content: Text(
        s,
        style: TextStyles.headlineLargeDark(context).copyWith(color: textColor),
      ),
      duration: Duration(seconds: 1),
    ));
  }

  static Future<bool> showDeleteMessageDialog(BuildContext context,
      bool yesNoButtons, String mainTitle, String subTitle) async {
    return await showDialog(
        context: context,
        builder: (context) => Directionality(
              textDirection: TextDirection.rtl,
              child: AlertDialog(
                  title: Align(
                    alignment: Alignment.centerRight,
                    child: CircleAvatar(
                        backgroundColor: ColorManager.lightGrey,
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context, false);
                          },
                          child: Icon(
                            Icons.close,
                            color: ColorManager.mainBlack,
                          ),
                        )),
                  ),
                  backgroundColor: ColorManager.mainWhite,
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          mainTitle,
                          style: TextStyles.headlineMediumDark(context)
                              .copyWith(
                                  color: ColorManager.mainBlack,
                                  fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: 70.h,
                        width: 200.w,
                        child: Text(subTitle,
                            textAlign: TextAlign.center,
                            style:
                                TextStyles.headlineSmallDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                              fontWeight: FontWeight.w400,
                            )),
                      ),
                    ],
                  ),
                  actions: (yesNoButtons)
                      ? [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              AppTextButton(
                                  borderColor: Colors.red,
                                  borderRadius: 8,
                                  buttWidth: 80.w,
                                  buttHeight: 40.h,
                                  backgroundColor: ColorManager.mainWhite,
                                  textStyle:
                                      TextStyles.headlineSmallDark(context)
                                          .copyWith(color: Colors.red),
                                  onPressed: () {
                                    Navigator.pop(context, true);
                                  },
                                  buttonText: 'حذف'),
                              AppTextButton(
                                  borderRadius: 8,
                                  buttWidth: 80.w,
                                  buttHeight: 40.h,
                                  textStyle:
                                      TextStyles.headlineSmallLight(context),
                                  backgroundColor: ColorManager.mainGreen,
                                  onPressed: () {
                                    Navigator.pop(context, false);
                                  },
                                  buttonText: 'إلغاء')
                            ],
                          ),
                        ]
                      : [
                          TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text('موافق'))
                        ]),
            ));
  }

  static showSuccessMessageDialog(
    BuildContext context,
  ) async {
    return await showDialog(
        context: context,
        builder: (context) => Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
                title: Align(
                  alignment: Alignment.centerRight,
                  child: CircleAvatar(
                      backgroundColor: ColorManager.lightGrey,
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context, false);
                        },
                        child: Icon(
                          Icons.close,
                          color: ColorManager.mainBlack,
                        ),
                      )),
                ),
                backgroundColor: ColorManager.mainWhite,
                content: IntrinsicHeight(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset('assets/images/ok.jpg',
                          width: 100.w, height: 100.h)),
                  Text(' تم إرسال الطلب بنجاح',
                      style: TextStyles.headlineMediumDark(context).copyWith(
                        color: ColorManager.mainBlack,
                        fontWeight: FontWeight.bold,
                      )),
                  SizedBox(
                    width: 190.w,
                    child: Text(
                      'تم إرسال الطلبية بنجاح، وجارٍ معالجتها. يمكنك متابعة حالتها من خلال قائمة الطلبات',
                      textAlign: TextAlign.center,
                      style: TextStyles.headlineSmallDark(context).copyWith(
                        color: ColorManager.subTitleColor,
                      ),
                    ),
                  )
                ])))));
  }
}
