import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/main_class.dart';

class BillPayssearchWidget extends StatelessWidget {
  const BillPayssearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 70.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                    ),
                    child: AppFormTextField(
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: const Icon(
                            Icons.search,
                            color: ColorManager.subTitleColor,
                            size: 35,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: ColorManager.lightGrey,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 15.h),
                        borderRadius: 8,
                        hintStyle: TextStyles.titleLargeDark(context)
                            .copyWith(color: ColorManager.subTitleColor),
                        hintText: 'ابحث بالاسم/رقم الهاتف',
                        validator: (value) => null,
                        onChanged: (value) => null),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: AppFormTextField(
                        suffixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: const Icon(
                            Icons.search,
                            color: ColorManager.subTitleColor,
                            size: 35,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: ColorManager.lightGrey,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 15.h),
                        borderRadius: 8,
                        hintStyle: TextStyles.titleLargeDark(context)
                            .copyWith(color: ColorManager.subTitleColor),
                        hintText: '12/12/2025',
                        validator: (value) => null,
                        onChanged: (value) => null),
                  ),
                ),
              ],
            ),
          ),
          spacingHorizontal(5.w),
          Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: AppTextButton(
                    borderRadius: 8,
                    borderWidth: 2.0,
                    buttHeight: 55.h,
                    backgroundColor: ColorManager.mainWhite,
                    buttonText: 'إضافة فاتورة',
                    textStyle: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.mainGreen,
                        fontWeight: FontWeight.w500),
                    icon: CircleAvatar(
                      radius: 14.r,
                      backgroundColor: ColorManager.mainGreen,
                      child: const Icon(
                        Icons.add,
                        size: 30,
                        color: ColorManager.mainWhite,
                      ),
                    ),
                    onPressed: () {
                      MainClass.currPageIndex = 6;
                      MainClass.pageController.jumpToPage(
                        MainClass.currPageIndex,
                      );
                    }),
              ))
        ],
      ),
    );
  }
}
