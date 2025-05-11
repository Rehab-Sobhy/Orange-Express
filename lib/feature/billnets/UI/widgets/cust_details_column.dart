import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../bill_pays/logic/cubit/bill_pays_cubit.dart';
import '../../../bill_pays/logic/states/bill_pays_states.dart';

class CustDetailsColumn extends StatelessWidget {
  final int? index;
  final bool isTrader;
  const CustDetailsColumn({
    super.key,
    required this.index,
    required this.isTrader,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BillPaysCubit>();
    var data = cubit.billpaysResponse!.data!;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('بيان الطلبية',
                  style: TextStyles.headlineSmallDark(context).copyWith(
                      color: ColorManager.darkOrange,
                      fontWeight: FontWeight.w500)),
              Spacer(),
              Visibility(
                visible: !isTrader,
                child: BlocBuilder<BillPaysCubit, BillPaysStates>(
                  builder: (context, state) => state is BillPaysStatesLoading
                      ? const CircularProgressIndicator()
                      : Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                          ),
                          child: InkWell(
                            onTap: () {
                              if (cubit.exportList.contains(data[index!].id!)) {
                                cubit.removeFromExportList(data[index!].id!);
                              } else {
                                cubit.addToExportList(data[index!].id!);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      (cubit.exportList
                                              .contains(data[index!].id!))
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      size: 7.sp,
                                      color: (cubit.exportList
                                              .contains(data[index!].id!))
                                          ? ColorManager.darkOrange
                                          : ColorManager.mediumGrey,
                                    ),
                                    Text(
                                      'طباعة',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: (cubit.exportList.contains(
                                                      data[index!].id!))
                                                  ? ColorManager.darkOrange
                                                  : ColorManager.mediumGrey),
                                    ),
                                  ]),
                            ),
                          ),
                        ),
                ),
              ),
              Visibility(
                visible: !isTrader,
                child: InkWell(
                  onTap: () async {
                    await MainClass.showDeleteMessageDialog(
                            context,
                            true,
                            'إنهاء الطلبية',
                            'هل تريد بالفعل تغيير حالة إنتهاء الطلبية؟')
                        .then((value) async {
                      if (value == true) {
                        var cubit = context.read<BillAddCubit>();
                        cubit.vendorId = data[index!].vedor_id ?? 0;
                        cubit.currPayType = data[index!].pay_type ?? 0;
                        cubit.vendorTextController.text =
                            data[index!].vendor_name ?? '';
                        cubit.cobonNumberTextController.text =
                            data[index!].cobon_number ?? '';
                        cubit.recieverTextController.text =
                            data[index!].receiver ?? '';
                        cubit.recieverPhoneTextController.text =
                            data[index!].receiver_phone ?? '';
                        cubit.emaraTextController.text =
                            data[index!].emira ?? '';
                        cubit.areaTextController.text = data[index!].area ?? '';
                        cubit.orderFeeTextController.text =
                            '${data[index!].order_fees ?? 0}';
                        cubit.deliveryTextController.text =
                            '${data[index!].delivery_fees ?? 0}';
                        cubit.totalTextController.text =
                            '${data[index!].total ?? 0}';
                        cubit.notesTextController.text =
                            data[index!].notes ?? '';
                        cubit.billDateTextController.text =
                            data[index!].date ?? '';
                        cubit.driverId = data[index!].driver_id ?? 0;
                        cubit.driverNameTextController.text =
                            data[index!].driver_name ?? '';

                        MainClass.currBillId = data[index!].id ?? 0;
                        MainClass.currBillState =
                            data[index!].status ?? 'Pending';
                        cubit.currIsFinished =
                            data[index!].is_finished == 0 ? 1 : 0;
                        await cubit.updateBillPay(context).then((value) {
                          //
                          if (value) {
                            context.read<BillPaysCubit>().getBillPays(context);
                            //MainClass.currGettingpage = 1;
                            //context.read<BillPaysCubit>().getBillPays(context);
                            MainClass.showMessageSnack(
                                context,
                                'تم التعديل بنجاح',
                                ColorManager.mainGreen,
                                ColorManager.mainWhite);
                          }
                        });
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            data[index!].is_finished == 0
                                ? Icons.check_box_outline_blank
                                : Icons.check_box,
                            size: 7.sp,
                            color: data[index!].is_finished == 0
                                ? ColorManager.mediumGrey
                                : ColorManager.darkOrange,
                          ),
                          Text(
                            data[index!].is_finished == 0 ? 'غير خالص' : 'خالص',
                            style: TextStyles.titleLargeDark(context).copyWith(
                                color: data[index!].is_finished == 0
                                    ? ColorManager.mediumGrey
                                    : ColorManager.darkOrange),
                          ),
                        ]),
                  ),
                ),
              ),
            ],
          ),
        ),
        spacingVertical(8.0.h),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('اسم العميل',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 2.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorManager.accountBackColor,
                                  ),
                                  height: 45.h,
                                  width: 15.w,
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: FittedBox(
                                      child: Text(
                                          data[index!].receiver == null
                                              ? ''
                                              : data[index!].receiver![0],
                                          style:
                                              TextStyles.titleLargeDark(context)
                                                  .copyWith(
                                                      color: ColorManager
                                                          .mainWhite)),
                                    ),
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
                        Text('رقم الهاتف',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(data[index!].receiver_phone ?? '',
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
                        Text('الإمارة', style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                              context
                                      .read<BillPaysCubit>()
                                      .billpaysResponse!
                                      .data![index!]
                                      .emira ??
                                  '',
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
                        Text('المنطقة', style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                              context
                                      .read<BillPaysCubit>()
                                      .billpaysResponse!
                                      .data![index!]
                                      .area ??
                                  '',
                              style: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.subTitleColor)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('اسم التاجر',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Padding(
                              //   padding:
                              //       const EdgeInsets.symmetric(horizontal: 8.0),
                              //   child: Container(
                              //     decoration: BoxDecoration(
                              //       shape: BoxShape.circle,
                              //       color: ColorManager.accountBackColor,
                              //     ),
                              //     height: 45.h,
                              //     width: 15.w,
                              //     child: Center(
                              //       child: Text(
                              //           data[index!].vendor_name == null
                              //               ? ''
                              //               : data[index!].receiver![0],
                              //           style: TextStyles.headlineSmallLight(
                              //               context)),
                              //     ),
                              //   ),
                              // ),

                              Expanded(
                                child: Text(data[index!].vendor_name ?? '',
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
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('إسم المندوب',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(data[index!].driver_name ?? '',
                              style: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.subTitleColor)),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                ],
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
