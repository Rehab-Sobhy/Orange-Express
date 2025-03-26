import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustDetailsColumn extends StatelessWidget {
  const CustDetailsColumn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('تفاصيل العميل',
            style: TextStyles.headlineSmallDark(context).copyWith(
                color: ColorManager.darkOrange, fontWeight: FontWeight.w500)),
        spacingVertical(8.0.h),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('اسم العميل', style: TextStyles.tableHeader(context)),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Row(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: CircleAvatar(
                              backgroundColor: ColorManager.accountBackColor,
                              radius: 20.r,
                              child: FittedBox(
                                child: Text('ه م',
                                    style: TextStyles.titleSmallLight(context)),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text('هانى محمد عبد الله محمد',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyles.titleLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.subTitleColor)),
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
                    Text('رقم الهاتف', style: TextStyles.tableHeader(context)),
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
                              child: Text('+201 000 0000',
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
                    Text('الإمارة', style: TextStyles.tableHeader(context)),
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
                              child: Text('بريدة',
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
                    Text('المنطقة', style: TextStyles.tableHeader(context)),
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
                              child: Text('الساحل',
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
