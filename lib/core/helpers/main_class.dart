import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../feature/bill_add/UI/bill_add_Page.dart';
import '../../feature/bill_pays/UI/billpays_page.dart';
import '../../feature/billnets/UI/bill_net_page.dart';
import '../../feature/dashboard/UI/dashboard_page.dart';
import '../../feature/drivers/UI/drivers_page.dart';
import '../../feature/notifications/UI/notifications_page.dart';
import '../../feature/settings/UI/settings_page.dart';
import '../../feature/traders/UI/traders_page.dart';
import '../Theming/colors.dart';
import '../Theming/styles.dart';

class MainClass {
  static String? currProductName = 'Orange Express';
  static int currProductId = 0;
  static String? troubleshootHeader = '';
  static String? currUserToken =
      '73|mGnL20BNlbmPRH8Jxsna9tOiCyI4P0FuRxMF4MLO14363e2d';
  static String currCategory = '';
  static bool fromCategories = false;
  static final List<Widget> pages = [
    DashboardPage(), //0
    TradersPage(), //1
    DriversPage(), //2
    BillPaysPage(), //3
    BillNetPage(
      isDriver: false,
    ), //4
    BillNetPage(
      isDriver: true,
    ), //5
    NotificationsPage(), //6
    BillAddPage(), //7
    SettingsPage(), //8
  ];
  static List<dynamic> currItemImages = [];

  static int currPageIndex = 0;

  static var pageController = PageController();

  static String fontFamily = 'DIN Next LT Arabic';

  static var currYear = DateTime.now().year;

  static var currMonth = DateTime.now().month;

  static String currWeek = 'الأول';

  static int traderPageIndex = -1;

  static int driverPageIndex = -1;

  static String currency = 'درهم';

  static int billpaysPageIndex = -1;

  static bool isDataLoaded = false;

  static var scaffoldKey = GlobalKey<ScaffoldState>();

  static String currUserName = '';
  static String currDateStr = '';

  static int perPage = 10;

  static int currBillId = 0;

  static bool xNewBill = true;

  static bool isNoneBorder = false;

  static List<String> screenNames = [
    'الصفحة الرئيسية',
    'التجار',
    'المندوبين',
    'الفواتير و المدفوعات',
    'مستخلص الفواتير',
    'الاشعارات',
  ];

  static String currUserImage =
      'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1';

  static int currTraderId = 0;

  static int currDriverId = 0;

  static DateTime currFromDate = DateTime.now();

  static DateTime currDateTo = DateTime.now();

  static String currBillState = 'All';

  static String FCM_TOKEN =
      "dyDL1z_PQV-AyDF6VnPXXq:APA91bFFfTzLVWMBTP-AFnM6PLwImJL7pkzuiYQMT746qB8duwmuO21Kh5nJEEbJ9W2YZIeWIoKE0i7XdCzOu42ITjXtmLOBW9NXbYa2qeUK7uMs5T6EBmQjj";

  static int currGettingpage = 1;

  static List<int> currFinished = [];

  static int custIndex = 0; //0 for Orange Express, 1

  //static String defaultImageLink = 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png';

  static void showMessageSnack(
      BuildContext context, String s, Color backgroundColor, Color textColor) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      padding: const EdgeInsets.all(8.0),
      behavior: SnackBarBehavior.floating,
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: backgroundColor,
      content: Text(
        s,
        style: TextStyles.headlineLargeDark(context).copyWith(color: textColor),
      ),
      duration: Duration(seconds: 2),
    ));
  }

  static void showDialogMessage(
      BuildContext context, String s, Widget content, bool withButtons) {
    showDialog<void>(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: ColorManager.mainWhite,
          title: (s.isNotEmpty)
              ? Text(
                  s,
                  style: TextStyles.headlineLargeDark(context)
                      .copyWith(color: ColorManager.mainBlack),
                  textAlign: TextAlign.center,
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      backgroundColor: ColorManager.lightGrey,
                      child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.close)),
                    ),
                  ],
                ),
          content: content,
          actions: (withButtons)
              ? <Widget>[
                  TextButton(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'حسناً',
                        style: TextStyles.headlineSmallDark(context)
                            .copyWith(color: ColorManager.mainBlack),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ]
              : null,
        ),
      ),
    );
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
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                AppTextButton(
                                    borderColor: Colors.red,
                                    borderRadius: 8,
                                    buttWidth: 80.w,
                                    buttHeight: 60.h,
                                    backgroundColor: ColorManager.mainWhite,
                                    onPressed: () {
                                      Navigator.pop(context, true);
                                    },
                                    buttonText: Text('نعم',
                                        style:
                                            TextStyles.titleLargeLight(context)
                                                .copyWith(
                                          color: Colors.red,
                                        ))),
                                AppTextButton(
                                    borderRadius: 8,
                                    buttWidth: 80.w,
                                    buttHeight: 60.h,
                                    backgroundColor: ColorManager.mainGreen,
                                    onPressed: () {
                                      Navigator.pop(context, false);
                                    },
                                    buttonText: Text('لا',
                                        style:
                                            TextStyles.titleLargeLight(context)
                                                .copyWith(
                                          color: ColorManager.mainWhite,
                                        )))
                              ],
                            ),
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

  static void showErrorMessageDialog(BuildContext buildContext, String title,
      String message, Color statusRed, Color mainWhite) {
    showDialog(
        context: buildContext,
        builder: (context) => Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
                title: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          title,
                          style: TextStyles.headlineMediumDark(context)
                              .copyWith(
                                  color: statusRed,
                                  fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Align(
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
                  ],
                ),
                backgroundColor: ColorManager.mainWhite,
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        message,
                        style: TextStyles.headlineSmallDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text('موافق'))
                ])));
  }

//   static void notifyWindows() {
//     final _winNotifyPlugin =
//         WindowsNotification(applicationId: 'Orange_Express');

// // create new NotificationMessage instance with id, title, body, and images
//     NotificationMessage message = NotificationMessage.fromPluginTemplate(
//       'Orange_Express',
//       "تنبيه هام",
//       "يوجد تنبيهات برجاء مراجعتها",
//     );

// // show notification
//     _winNotifyPlugin.showNotificationPluginTemplate(message);
//   }
}
