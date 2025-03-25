import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';

import 'core/Routing/app_router.dart';
import 'core/Routing/routes.dart';
import 'core/Theming/colors.dart';
import 'core/networking/api_constants.dart';

class OrangeExpressApp extends StatefulWidget {
  final AppRouter appRouter;
  const OrangeExpressApp({super.key, required this.appRouter});

  @override
  State<OrangeExpressApp> createState() => _OrangeExpressAppState();
}

class _OrangeExpressAppState extends State<OrangeExpressApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: Directionality(
        textDirection: ApiConstants.langStr == 'ar'
            ? TextDirection.rtl
            : TextDirection.ltr,
        child: GetMaterialApp(
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('ar', 'EG'),
          ],
          locale: ApiConstants.lang(ApiConstants.langStr),
          fallbackLocale: ApiConstants.lang(ApiConstants.langStr),
          theme: ThemeData(
            primaryColor: ColorManager.mainGreen,
            scaffoldBackgroundColor: ColorManager.mainWhite,
          ),
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.splashScreen,
          onGenerateRoute: widget.appRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
