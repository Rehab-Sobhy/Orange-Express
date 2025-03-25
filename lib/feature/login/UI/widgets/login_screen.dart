import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/extensions.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/Routing/routes.dart';
import '../../../../core/Theming/styles.dart';
import '../../../../core/wedgits/app_text_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Row(
          children: [
            Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text('مرحبا بك مع',
                                style: TextStyles.headlineLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.subTitleColor)),
                            spacingVertical(8.0.w),
                            Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: Container(
                                width: 50.w,
                                height: 40.h,
                                decoration: const BoxDecoration(
                                    color: ColorManager.mainGreen,
                                    image: DecorationImage(
                                        image: AssetImage(
                                          'assets/images/login_logo.png',
                                        ),
                                        fit: BoxFit.fill)),
                              ),
                            ),
                            spacingVertical(8.0.w),
                            Text('تسجيل الدخول كشركه',
                                style: TextStyles.headlineLargeDark(context)
                                    .copyWith(color: ColorManager.mainBlack)),
                            spacingVertical(8.0.w),
                            Text('رقم الهاتف',
                                style: TextStyles.titleLargeDark(context)
                                    .copyWith(color: ColorManager.mainBlack)),
                            AppFormTextField(
                                hintStyle: TextStyles.titleLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.subTitleColor),
                                hintText: 'ادخل رقم الهاتف',
                                validator: (Value) {
                                  return (Value!.isEmpty)
                                      ? 'ادخل رقم الهاتف'
                                      : null;
                                },
                                onChanged: (_) {}),
                            Text('كلمة المرور',
                                style: TextStyles.titleLargeDark(context)
                                    .copyWith(color: ColorManager.mainBlack)),
                            AppFormTextField(
                                hintStyle: TextStyles.titleLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.subTitleColor),
                                isObscureText: true,
                                hintText: 'أدخل كلمة المرور',
                                validator: (Value) {
                                  return (Value!.isEmpty)
                                      ? 'ادخل كلمة المرور'
                                      : null;
                                },
                                onChanged: (_) {})
                          ],
                        ),
                        spacingVertical(16.0.w),
                        AppTextButton(
                          borderRadius: 8.0.r,
                          textStyle: TextStyles.headlineLargeLight(context),
                          buttonText: 'تسجيل الدخول',
                          onPressed: () {
                            context.pushReplacementNamed(Routes.homeScreen);
                          },
                          buttWidth: double.infinity.w,
                          buttHeight: 50.h,
                        ),
                        spacingVertical(8.0.w),
                        Center(
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'إذا نسيت كلمة المرور ',
                                  style: TextStyles.titleMediumDark(context)
                                      .copyWith(
                                    color: ColorManager.subTitleColor,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {},
                                  child: Text(
                                    'تواصل مع الشركه لاستعادتها',
                                    style: TextStyles.titleMediumDark(context),
                                  ),
                                ),
                              ]),
                        )
                      ]),
                )),
            Expanded(
              flex: 2,
              child: Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/login_image.png'),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: 45.0, left: 45.0),
                            child: SvgPicture.asset(
                              'assets/svgs/app_logo.svg',
                              width: MediaQuery.of(context).size.width * 0.3.w,
                              height:
                                  MediaQuery.of(context).size.height * 0.1.h,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
