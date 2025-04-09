import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/main_class.dart';
import '../../../bill_pays/logic/cubit/bill_pays_cubit.dart';

class BillHeaderColumn extends StatelessWidget {
  final int? index;
  const BillHeaderColumn({
    super.key,
    required this.index,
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
                      child: Text(
                          context
                                  .read<BillPaysCubit>()
                                  .billpaysResponse!
                                  .data![index!]
                                  .cobon_number ??
                              '',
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
                    Text('رسوم الطلبية',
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
                              child: Text(
                                  '${context.read<BillPaysCubit>().billpaysResponse!.data![index!].order_fees} ${MainClass.currency}',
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
                    Text('رسوم التوصيل',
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
                              child: Text(
                                  '${context.read<BillPaysCubit>().billpaysResponse!.data![index!].delivery_fees} ${MainClass.currency}',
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
                    Text('الاجمالي', style: TextStyles.tableHeader(context)),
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
                                  '${context.read<BillPaysCubit>().billpaysResponse!.data![index!].total} ${MainClass.currency}',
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
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0),
                                    child: CircleAvatar(
                                      backgroundColor: _getStatusColor(
                                          context,
                                          context
                                              .read<BillPaysCubit>()
                                              .billpaysResponse!
                                              .data![index!]
                                              .status!),
                                      radius: 6.r,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                        context
                                            .read<BillPaysCubit>()
                                            .billpaysResponse!
                                            .data![index!]
                                            .status!,
                                        style: TextStyles.tableHeader(context)
                                            .copyWith(
                                                color: _getStatusColor(
                                          context,
                                          context
                                              .read<BillPaysCubit>()
                                              .billpaysResponse!
                                              .data![index!]
                                              .status!,
                                        ))),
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

Color _getStatusColor(BuildContext context, String s) {
  switch (s) {
    case 'pending':
      return ColorManager.mainGreen;
    case 'accepted':
      return ColorManager.statusGreen;
    case 'rejected':
      return ColorManager.statusRed;
    default:
      return ColorManager.mainGreen;
  }
}
