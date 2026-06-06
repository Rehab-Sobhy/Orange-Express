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

class CustDetailsColumn extends StatefulWidget {
  final int? index;
  final bool isTrader;
  const CustDetailsColumn({
    super.key,
    required this.index,
    required this.isTrader,
  });

  @override
  State<CustDetailsColumn> createState() => _CustDetailsColumnState();
}

class _CustDetailsColumnState extends State<CustDetailsColumn> {
  bool isChecked = false;
  @override
  void initState() {
    var cubit = context.read<BillPaysCubit>();
    var data = cubit.billpaysResponse!.data!;

    super.initState();
    if (!cubit.checkedItems.contains(data[widget.index!].id!)) {
      if (cubit.selectAll) {
        if (!cubit.checkedItems.contains(data[widget.index!].id!)) {
          cubit.checkedItems.add(data[widget.index!].id!);
        }
      }
      isChecked = cubit.selectAll;
    } else {
      isChecked = !isChecked;
    }
  }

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
              BlocBuilder<BillPaysCubit, BillPaysStates>(
                builder: (context, state) => Visibility(
                  visible: context.read<BillPaysCubit>().isFinishedFilter != 2,
                  child: InkWell(
                    onTap: () {
                      var cubit = context.read<BillPaysCubit>();
                      isChecked = !isChecked;
                      if (isChecked == true) {
                        if (!cubit.checkedItems
                            .contains(data[widget.index!].id!)) {
                          cubit.checkedItems.add(data[widget.index!].id!);
                        }
                      } else {
                        if (cubit.checkedItems
                            .contains(data[widget.index!].id!)) {
                          cubit.checkedItems.remove(data[widget.index!].id!);
                        }
                      }
                      setState(() {});
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Visibility(
                          visible:
                              context.read<BillPaysCubit>().isFinishedFilter !=
                                  -1,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Checkbox(
                                activeColor: ColorManager.darkOrange,
                                value: isChecked,
                                onChanged: (value) {}),
                          ),
                        ),
                        Text(
                            '${context.read<BillPaysCubit>().isFinishedFilter != -1 ? 'تحديد' : 'بيـــان'} الطلبية',
                            style: TextStyles.headlineSmallDark(context)
                                .copyWith(
                                    color: isChecked
                                        ? ColorManager.darkOrange
                                        : ColorManager.mediumGrey,
                                    fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
              ),
              Spacer(),
              Visibility(
                visible: !widget.isTrader,
                child: BlocBuilder<BillPaysCubit, BillPaysStates>(
                  builder: (context, state) => state is BillPaysStatesLoading
                      ? const CircularProgressIndicator()
                      : Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                          ),
                          child: InkWell(
                            onTap: () {
                              if (cubit.exportList
                                  .contains(data[widget.index!].id!)) {
                                cubit.removeFromExportList(
                                    data[widget.index!].id!);
                              } else {
                                cubit.addToExportList(data[widget.index!].id!);
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      (cubit.exportList.contains(
                                              data[widget.index!].id!))
                                          ? Icons.check_box
                                          : Icons.check_box_outline_blank,
                                      size: 7.sp,
                                      color: (cubit.exportList.contains(
                                              data[widget.index!].id!))
                                          ? ColorManager.darkOrange
                                          : ColorManager.mediumGrey,
                                    ),
                                    Text(
                                      'طباعة',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: (cubit.exportList.contains(
                                                      data[widget.index!].id!))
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
                visible: !widget.isTrader,
                child: InkWell(
                  onTap: () async {
                    await MainClass.showDeleteMessageDialog(
                            context,
                            true,
                            'إنهاء الطلبية',
                            'هل تريد بالفعل تغيير حالة إنتهاء الطلبية؟')
                        .then((value) async {
                      if (value == true) {
                        var cubitPays = context.read<BillPaysCubit>();
                        cubitPays.checkedItems = [];
                        cubitPays.checkedItems.add(data[widget.index!].id!);
                        cubitPays.finishMultiBills(context).then((value) {
                          if (value!) {
                            MainClass.showMessageSnack(
                                context,
                                'تم التعديل بنجاح',
                                ColorManager.mainGreen,
                                ColorManager.mainWhite);
                          }
                          cubitPays.getBillPays(context);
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
                            data[widget.index!].is_finished == 0
                                ? Icons.check_box_outline_blank
                                : Icons.check_box,
                            size: 7.sp,
                            color: data[widget.index!].is_finished == 0
                                ? ColorManager.mediumGrey
                                : ColorManager.darkOrange,
                          ),
                          Text(
                            data[widget.index!].is_finished == 0
                                ? 'غير خالص'
                                : 'خالص',
                            style: TextStyles.titleLargeDark(context).copyWith(
                                color: data[widget.index!].is_finished == 0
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
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('إسم العميل',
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
                                          data[widget.index!].receiver == null
                                              ? ''
                                              : data[widget.index!]
                                                  .receiver![0],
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
                                child: Text(data[widget.index!].receiver ?? '',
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
                          child: Text(data[widget.index!].receiver_phone ?? '',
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
                                      .data![widget.index!]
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
                                      .data![widget.index!]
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
                              Expanded(
                                child: Text(
                                    data[widget.index!].vendor_name ?? '',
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
                          child: Text(data[widget.index!].driver_name ?? '',
                              style: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.subTitleColor)),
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
                        Text('تاريخ التسجيل',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(data[widget.index!].date ?? '',
                              style: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.subTitleColor)),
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
                        Text('مرات التأجيل',
                            style: TextStyles.tableHeader(context)),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                              '${data[widget.index!].delay_counter ?? '0'}',
                              style: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.subTitleColor)),
                        ),
                      ],
                    ),
                  ),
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
