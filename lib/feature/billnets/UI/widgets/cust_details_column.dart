import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../bill_pays/logic/cubit/bill_pays_cubit.dart';

class CustDetailsColumn extends StatelessWidget {
  final int? index;
  const CustDetailsColumn({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var data = context.read<BillPaysCubit>().billpaysResponse!.data!;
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
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ColorManager.accountBackColor,
                              ),
                              height: 45.h,
                              width: 15.w,
                              child: Center(
                                child: Text(
                                    data[index!].receiver == null
                                        ? ''
                                        : data[index!].receiver![0],
                                    style:
                                        TextStyles.headlineSmallLight(context)),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(data[index!].receiver ?? '',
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
                              child: Text(data[index!].receiver_phone ?? '',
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
                              child: Text(
                                  context
                                          .read<BillPaysCubit>()
                                          .billpaysResponse!
                                          .data![index!]
                                          .emira ??
                                      '',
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
                              child: Text(
                                  context
                                          .read<BillPaysCubit>()
                                          .billpaysResponse!
                                          .data![index!]
                                          .area ??
                                      '',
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
