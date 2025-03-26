import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/main_class.dart';

class BillHeaderColumn extends StatelessWidget {
  const BillHeaderColumn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('تفاصيل الطلبية',
            style: TextStyles.headlineSmallDark(context).copyWith(
                color: ColorManager.darkOrange, fontWeight: FontWeight.w500)),
        spacingVertical(8.0.h),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('رقم الكوبون', style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Text('0123456789',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.titleLargeDark(context)
                              .copyWith(color: ColorManager.subTitleColor)),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('التوصيل', style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: SizedBox(
                              height: 20.h,
                              child: SizedBox(),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text('50.00 ${MainClass.currency}',
                                  style: TextStyles.titleLargeDark(context)
                                      .copyWith(
                                          color: ColorManager.subTitleColor)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الإجمالي', style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: SizedBox(
                              height: 20.h,
                              child: SizedBox(),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text('65.00 ${MainClass.currency}',
                                  style: TextStyles.titleLargeDark(context)
                                      .copyWith(
                                          color: ColorManager.subTitleColor)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('الباقي', style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: SizedBox(
                              height: 20.h,
                              child: SizedBox(),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text('955.00 ${MainClass.currency}',
                                  style: TextStyles.titleLargeDark(context)
                                      .copyWith(
                                          color: ColorManager.subTitleColor)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('حالة الطلبية',
                        style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: SizedBox(
                              height: 20.h,
                              child: SizedBox(),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: ColorManager.lightGreen,
                                    radius: 4.r,
                                  ),
                                  Expanded(
                                    child: Text('مستلمة',
                                        style: TextStyles.tableHeader(context)
                                            .copyWith(
                                                color:
                                                    ColorManager.lightGreen)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(
          height: 1.h,
          color: ColorManager.lightGrey,
          thickness: 1.5,
        ),
        spacingVertical(5.0.h),
      ],
    );
  }
}
