import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/main_class.dart';

class DriverRow extends StatelessWidget {
  const DriverRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'إختيار مندوب',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: InkWell(
                        onTap: () {
                          MainClass.showMessageSnack(context, 'لا يوجد',
                              Colors.red, ColorManager.mainWhite);
                        },
                        child: DropdownMenu(
                          width: double.infinity,
                          enabled: false,
                          menuStyle: MenuStyle(
                            elevation: WidgetStatePropertyAll(5.0),
                            backgroundColor:
                                WidgetStatePropertyAll(ColorManager.mainWhite),
                          ),
                          hintText: 'أدخل اسم المندوب',
                          inputDecorationTheme: InputDecorationTheme(
                            hintStyle: TextStyles.titleLargeDark(context)
                                .copyWith(color: ColorManager.subTitleColor),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 16.h),
                            filled: true,
                            fillColor: ColorManager.mainWhite,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                  color: ColorManager.lightGrey, width: 2),
                            ),
                          ),
                          dropdownMenuEntries: [
                            DropdownMenuEntry(
                              label: 'اسم التاجر',
                              value: 'اسم التاجر',
                            ),
                            DropdownMenuEntry(
                              label: 'اسم التاجر',
                              value: 'اسم التاجر',
                            ),
                          ],
                        ),
                      ),
                    ))
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'التاريخ',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: InkWell(
                        onTap: () {
                          MainClass.showMessageSnack(context, 'لا يوجد',
                              Colors.red, ColorManager.mainWhite);
                        },
                        child: DropdownMenu(
                          width: double.infinity,
                          enabled: false,
                          menuStyle: MenuStyle(
                            elevation: WidgetStatePropertyAll(5.0),
                            backgroundColor:
                                WidgetStatePropertyAll(ColorManager.mainWhite),
                          ),
                          hintText: 'DD/MM/YYYY',
                          inputDecorationTheme: InputDecorationTheme(
                            hintStyle: TextStyles.titleLargeDark(context)
                                .copyWith(color: ColorManager.subTitleColor),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 16.h),
                            filled: true,
                            fillColor: ColorManager.mainWhite,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                  color: ColorManager.lightGrey, width: 2),
                            ),
                          ),
                          dropdownMenuEntries: [
                            DropdownMenuEntry(
                              label: 'اسم التاجر',
                              value: 'اسم التاجر',
                            ),
                            DropdownMenuEntry(
                              label: 'اسم التاجر',
                              value: 'اسم التاجر',
                            ),
                          ],
                        ),
                      ),
                    ))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
