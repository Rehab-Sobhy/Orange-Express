import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/dashboard/dashboard_page.dart';
import 'package:Orange_Express/feature/dashboard/dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DateRowWidget extends StatelessWidget {
  const DateRowWidget({
    super.key,
    required this.minYear,
  });

  final int minYear;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: DropdownMenu(
                initialSelection: '${DateTime.now().year}',
                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: ColorManager.lighterGrey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                textStyle: TextStyles.titleLargeDark(context).copyWith(
                  fontWeight: FontWeight.w400,
                  color: ColorManager.subTitleColor,
                ),
                width: 55.w,
                label: Text('سنة',
                    style: TextStyles.titleLargeDark(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: ColorManager.subTitleColor,
                    )),
                dropdownMenuEntries: List.generate(
                    10,
                    (index) => DropdownMenuEntry(
                        label: '${minYear + index}',
                        value: '${minYear + index}'))),
          ),
          DropdownMenu(
              initialSelection: _getMonthName(DateTime.now().month),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: ColorManager.lighterGrey,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                  borderSide: BorderSide.none,
                ),
              ),
              textStyle: TextStyles.titleLargeDark(context).copyWith(
                fontWeight: FontWeight.w400,
                color: ColorManager.subTitleColor,
              ),
              width: 55.w,
              label: Text('شهر',
                  style: TextStyles.titleLargeDark(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: ColorManager.subTitleColor,
                  )),
              dropdownMenuEntries: List.generate(
                  12,
                  (index) => DropdownMenuEntry(
                        label: _getMonthName(index),
                        value: _getMonthName(index),
                      ))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: DropdownMenu(
                label: Text('الأسبوع',
                    style: TextStyles.titleLargeDark(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: ColorManager.subTitleColor,
                    )),
                initialSelection: 'الأول',
                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: ColorManager.lighterGrey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                    borderSide: BorderSide.none,
                  ),
                ),
                textStyle: TextStyles.titleLargeDark(context).copyWith(
                  fontWeight: FontWeight.w400,
                  color: ColorManager.subTitleColor,
                ),
                width: 55.w,
                dropdownMenuEntries: [
                  DropdownMenuEntry(
                    label: 'الأول',
                    value: 'الأول',
                  ),
                  DropdownMenuEntry(
                    label: 'الثاني',
                    value: 'الثاني',
                  ),
                  DropdownMenuEntry(
                    label: 'الثالث',
                    value: 'الثالث',
                  ),
                  DropdownMenuEntry(
                    label: 'الرابع',
                    value: 'الرابع',
                  ),
                ]),
          )
        ]),
      ),
    );
  }
}

String _getMonthName(int index) {
  switch (index) {
    case 0:
      return 'يناير';
    case 1:
      return 'فبراير';
    case 2:
      return 'مارس';
    case 3:
      return 'ابريل';
    case 4:
      return 'مايو';
    case 5:
      return 'يونيو';
    case 6:
      return 'يوليو';
    case 7:
      return 'اغسطس';
    case 8:
      return 'سبتمبر';
    case 9:
      return 'اكتوبر';
    case 10:
      return 'نوفمبر';
    case 11:
      return 'ديسمبر';
    default:
      return 'يناير';
  }
}
