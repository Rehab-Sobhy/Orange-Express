import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/bill_pays/data/models/bill_pays_response.dart';
import 'package:flutter/material.dart';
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
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const <int, TableColumnWidth>{
              0: FixedColumnWidth(50),
              1: FixedColumnWidth(150),
              2: FixedColumnWidth(250),
              3: FixedColumnWidth(150),
              4: FixedColumnWidth(140),
              5: FixedColumnWidth(140),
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
                        style: TextStyles.tableHeader(context))),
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
                1: FixedColumnWidth(150),
                2: FixedColumnWidth(250),
                3: FixedColumnWidth(150),
                4: FixedColumnWidth(140),
                5: FixedColumnWidth(140),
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
                                  color: ColorManager.mainOffWhite, width: 1.5),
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
                                child: Text(
                                    widget.billPaysResponse.data![index].id
                                        .toString(),
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyles.tableHeader(context))),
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
                                      style:
                                          TextStyles.titleMediumLight(context)),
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
                                            color: ColorManager.subTitleColor),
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
                              child: Text(
                                widget.billPaysResponse.data![index]
                                        .cobon_number ??
                                    '',
                                style: TextStyles.tableHeader(context),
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
                              child: Text(
                                widget.billPaysResponse.data![index].date!,
                                style: TextStyles.tableHeader(context),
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
                                          backgroundColor: _statusColor(widget
                                              .billPaysResponse
                                              .data![index]
                                              .status!),
                                          radius: 6.r,
                                        ),
                                        Expanded(
                                            child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Text(
                                            widget.billPaysResponse.data![index]
                                                .status!,
                                            style: TextStyles.titleMediumDark(
                                                    context)
                                                .copyWith(
                                                    color: _statusColor(widget
                                                        .billPaysResponse
                                                        .data![index]
                                                        .status!)),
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
                                MainClass.currPageIndex = 6;
                                MainClass.xNewBill = false;
                                MainClass.currBillId =
                                    widget.billPaysResponse.data![index].id;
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
    );
  }
}

Color _statusColor(String s) {
  switch (s) {
    case 'accepted':
      return ColorManager.statusGreen;
    case 'pending':
      return ColorManager.mainGreen;
    case 'cancelled':
      return ColorManager.statusRed;
    default:
      return ColorManager.statusRed;
  }
}
