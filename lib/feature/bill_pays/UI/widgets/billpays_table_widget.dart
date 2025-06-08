import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:Orange_Express/feature/bill_pays/data/models/bill_pays_response.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/styles.dart';

class BillPayssTableWidget extends StatefulWidget {
  final BillPaysResponse billPaysResponse;
  const BillPayssTableWidget({
    super.key,
    required this.billPaysResponse,
  });

  @override
  State<BillPayssTableWidget> createState() => _BillPayssTableWidgetState();
}

class _BillPayssTableWidgetState extends State<BillPayssTableWidget> {
  bool _isAllChecked = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity.w,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: const <int, TableColumnWidth>{
                0: FixedColumnWidth(50),
                1: FixedColumnWidth(180),
                2: FlexColumnWidth(),
                3: FixedColumnWidth(180), //FlexColumnWidth(),
                4: FixedColumnWidth(135),
                5: FixedColumnWidth(150),
                6: FixedColumnWidth(120),
              },
              border: TableBorder.all(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10.r),
                      topRight: Radius.circular(10.r)),
                  color: ColorManager.mainOffWhite,
                  width: 1,
                  style: BorderStyle.solid),
              children: [
                TableRow(children: [
                  TableCell(
                      child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Checkbox(
                      activeColor: ColorManager.mainOffWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                      side: const BorderSide(
                          color: ColorManager.mainOffWhite, width: 1.5),
                      value: _isAllChecked,
                      onChanged: (value) {
                        setState(() {
                          _isAllChecked = value!;
                        });
                      },
                    ),
                  )),
                  TableCell(
                      child: Text('الرقم التعريفي',
                          textAlign: TextAlign.center,
                          style: TextStyles.tableHeader(context).copyWith(
                            fontWeight: FontWeight.w500,
                            color: ColorManager.mainBlack,
                            fontSize: 6.sp,
                          ))),
                  TableCell(
                      child: Text(
                    'إسم التاجر',
                    textAlign: TextAlign.center,
                    style: TextStyles.tableHeader(context),
                  )),
                  TableCell(
                      child: Text(
                    'رقم الكوبون',
                    textAlign: TextAlign.center,
                    style: TextStyles.tableHeader(context),
                  )),
                  TableCell(
                      child: Text('التاريخ',
                          textAlign: TextAlign.center,
                          style: TextStyles.tableHeader(context))),
                  TableCell(
                      child: Text('حالة الطلبية',
                          textAlign: TextAlign.center,
                          style: TextStyles.tableHeader(context))),
                  TableCell(
                      child: Text('حذف',
                          textAlign: TextAlign.center,
                          style: TextStyles.titleMediumDark(context)
                              .copyWith(color: ColorManager.mainWhite))),
                ])
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5.0),
            child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: const <int, TableColumnWidth>{
                  0: FixedColumnWidth(50),
                  1: FixedColumnWidth(180),
                  2: FlexColumnWidth(),
                  3: FixedColumnWidth(180), //FlexColumnWidth(),
                  4: FixedColumnWidth(135),
                  5: FixedColumnWidth(150),
                  6: FixedColumnWidth(120),
                },
                border: TableBorder.all(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10.r),
                        bottomRight: Radius.circular(10.r)),
                    color: ColorManager.mainOffWhite,
                    width: 1,
                    style: BorderStyle.solid),
                children: widget.billPaysResponse.data != null
                    ? List.generate(
                        widget.billPaysResponse.data!.length,
                        (index) => TableRow(
                          children: [
                            TableCell(
                                child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Checkbox(
                                activeColor: ColorManager.mainOffWhite,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                                side: const BorderSide(
                                    color: ColorManager.mainOffWhite,
                                    width: 1.5),
                                value: _isAllChecked,
                                onChanged: (value) {
                                  setState(() {
                                    _isAllChecked = value!;
                                  });
                                },
                              ),
                            )), //
                            TableCell(
                                child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SizedBox(
                                  width: 45.w,
                                  child: Text((index + 1).toString(),
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              fontSize: 6.sp,
                                              color:
                                                  ColorManager.subTitleColor))),
                            )),
                            TableCell(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: ColorManager.darkGrey,
                                    radius: 20.r,
                                    child: Text(
                                        widget.billPaysResponse.data![index]
                                            .vendor_name!
                                            .substring(0, 1),
                                        style: TextStyles.titleMediumLight(
                                            context)),
                                  ),
                                  Expanded(
                                      child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 4.0),
                                    child: Text(
                                      widget.billPaysResponse.data![index]
                                          .vendor_name!,
                                      style: TextStyles.titleMediumDark(context)
                                          .copyWith(
                                              fontSize: 6.sp,
                                              color:
                                                  ColorManager.subTitleColor),
                                    ),
                                  )),
                                ],
                              ),
                            )),
                            TableCell(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: SizedBox(
                                  width: 25.w,
                                  height: 50.h,
                                  child: FittedBox(
                                    child: Text(
                                      widget.billPaysResponse.data![index]
                                              .cobon_number ??
                                          '',
                                      textAlign: TextAlign.center,
                                      style: TextStyles.titleMediumDark(context)
                                          .copyWith(
                                              fontSize: 6.sp,
                                              color:
                                                  ColorManager.subTitleColor),
                                    ),
                                  ),
                                ),
                              ),
                            )),
                            TableCell(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4.0),
                                child: FittedBox(
                                  child: Text(
                                    widget.billPaysResponse.data![index].date!,
                                    style: TextStyles.tableHeader(context),
                                  ),
                                ),
                              ),
                            )),
                            TableCell(
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: context
                                                .read<BillPaysCubit>()
                                                .getStatusColor(
                                                    context,
                                                    widget.billPaysResponse
                                                        .data![index].status!),
                                            radius: 8.r,
                                          ),
                                          Expanded(
                                              child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: SizedBox(
                                              width: 25.w,
                                              height: 40.h,
                                              child: FittedBox(
                                                child: Text(
                                                  context
                                                      .read<BillPaysCubit>()
                                                      .getStatusText(
                                                          context,
                                                          widget
                                                              .billPaysResponse
                                                              .data![index]
                                                              .status!),
                                                  style: TextStyles
                                                          .titleMediumDark(
                                                              context)
                                                      .copyWith(
                                                          color: context
                                                              .read<
                                                                  BillPaysCubit>()
                                                              .getStatusColor(
                                                                  context,
                                                                  widget
                                                                      .billPaysResponse
                                                                      .data![
                                                                          index]
                                                                      .status!)),
                                                ),
                                              ),
                                            ),
                                          ))
                                        ],
                                      ),
                                    ))),
                            TableCell(
                                child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: InkWell(
                                onTap: () {
                                  MainClass.currPageIndex = 7;
                                  MainClass.xNewBill = false;
                                  MainClass.currBillId =
                                      widget.billPaysResponse.data![index].id!;
                                  MainClass.currBillState = widget
                                      .billPaysResponse.data![index].status!;
                                  var cubit = context.read<BillAddCubit>();
                                  cubit.vendorId = widget.billPaysResponse
                                          .data![index].vedor_id ??
                                      -1;
                                  cubit.driverId = widget.billPaysResponse
                                          .data![index].driver_id ??
                                      -1;
                                  cubit.cobonNumberTextController.text = widget
                                          .billPaysResponse
                                          .data![index]
                                          .cobon_number ??
                                      '';
                                  cubit.billDateTextController.text = widget
                                              .billPaysResponse
                                              .data![index]
                                              .date ==
                                          ''
                                      ? DateTime.now()
                                          .toString()
                                          .substring(0, 10)
                                      : widget
                                          .billPaysResponse.data![index].date!;
                                  cubit.vendorTextController.text = widget
                                      .billPaysResponse
                                      .data![index]
                                      .vendor_name!;
                                  cubit.driverNameTextController.text = widget
                                      .billPaysResponse
                                      .data![index]
                                      .driver_name!;
                                  cubit.totalTextController.text = widget
                                              .billPaysResponse
                                              .data![index]
                                              .total ==
                                          null
                                      ? '0'
                                      : widget
                                          .billPaysResponse.data![index].total
                                          .toString();
                                  cubit.orderFeeTextController.text = widget
                                              .billPaysResponse
                                              .data![index]
                                              .order_fees ==
                                          null
                                      ? ''
                                      : widget.billPaysResponse.data![index]
                                          .order_fees
                                          .toString();

                                  cubit.deliveryTextController.text = widget
                                              .billPaysResponse
                                              .data![index]
                                              .delivery_fees ==
                                          null
                                      ? ''
                                      : widget.billPaysResponse.data![index]
                                          .delivery_fees
                                          .toString();
                                  cubit.recieverTextController.text = widget
                                          .billPaysResponse
                                          .data![index]
                                          .receiver ??
                                      "";
                                  cubit.recieverPhoneTextController.text =
                                      widget.billPaysResponse.data![index]
                                              .receiver_phone ??
                                          "";
                                  cubit.areaTextController.text = widget
                                          .billPaysResponse.data![index].area ??
                                      "";
                                  cubit.notesTextController.text = widget
                                          .billPaysResponse
                                          .data![index]
                                          .notes ??
                                      "";
                                  cubit.emaraTextController.text = widget
                                          .billPaysResponse
                                          .data![index]
                                          .emira ??
                                      "";
                                  cubit.currPayType = widget.billPaysResponse
                                          .data![index].pay_type ??
                                      0;
                                  cubit.currIsFinished = widget.billPaysResponse
                                          .data![index].is_finished ??
                                      0;
                                  cubit.countCost();
                                  MainClass.pageController
                                      .jumpToPage(MainClass.currPageIndex);
                                },
                                child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.remove_red_eye_outlined,
                                        ),
                                        Expanded(
                                            child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text('مشاهدة',
                                              style: TextStyles.titleSmallDark(
                                                      context)
                                                  .copyWith(
                                                      color: ColorManager
                                                          .mainBlack)),
                                        ))
                                      ],
                                    )),
                              ),
                            )),
                          ],
                        ),
                      )
                    : []),
          ),
        ],
      ),
    );
  }
}
