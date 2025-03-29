import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/Theming/styles.dart';

class BillPayssTableWidget extends StatefulWidget {
  const BillPayssTableWidget({
    super.key,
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
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SizedBox(
                    width: 45.w,
                    child: Text('الرقم التعريفي',
                        style: TextStyles.tableHeader(context)),
                  ),
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: ColorManager.mainWhite,
                        radius: 20.r,
                        child: Text('ه',
                            style: TextStyles.titleMediumLight(context)),
                      ),
                      Expanded(
                          child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: SizedBox(
                          width: 56.2.w,
                          child: Text(
                            'إسم التاجر',
                            style: TextStyles.tableHeader(context),
                          ),
                        ),
                      )),
                    ],
                  ),
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      'رقم الكوبون',
                      style: TextStyles.tableHeader(context),
                    ),
                  ),
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('التاريخ',
                            style: TextStyles.tableHeader(context)),
                      )),
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text('حالة الطلبية',
                            style: TextStyles.tableHeader(context)),
                      )),
                )),
                TableCell(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'assets/svgs/delete.svg',
                            colorFilter: ColorFilter.mode(
                                ColorManager.mainWhite, BlendMode.srcIn),
                          ),
                          Expanded(
                              child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text('حذف',
                                style: TextStyles.titleMediumDark(context)
                                    .copyWith(color: ColorManager.mainWhite)),
                          ))
                        ],
                      )),
                )),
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
              children: List.generate(
                9,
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
                          child: Text('125465578',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.tableHeader(context))),
                    )),
                    TableCell(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: ColorManager.darkGrey,
                            radius: 20.r,
                            child: Text('ه',
                                style: TextStyles.titleMediumLight(context)),
                          ),
                          Expanded(
                              child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Text(
                              'هبة عبد الله محمد محمد محمد',
                              style: TextStyles.titleMediumDark(context)
                                  .copyWith(color: ColorManager.subTitleColor),
                            ),
                          )),
                        ],
                      ),
                    )),
                    TableCell(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: InkWell(
                          onTap: () {},
                          child: Text(
                            '56489465',
                            style: TextStyles.tableHeader(context),
                          ),
                        ),
                      ),
                    )),
                    TableCell(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: InkWell(
                          onTap: () {},
                          child: Text(
                            '25/12/2025',
                            style: TextStyles.tableHeader(context),
                          ),
                        ),
                      ),
                    )),
                    TableCell(
                        child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: InkWell(
                              onTap: () {},
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    SvgPicture.asset('assets/svgs/edit.svg'),
                                    Expanded(
                                        child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: Text(
                                        'تعديل',
                                        style:
                                            TextStyles.titleMediumDark(context)
                                                .copyWith(
                                                    color: ColorManager
                                                        .subTitleColor),
                                      ),
                                    ))
                                  ],
                                ),
                              ),
                            ))),
                    TableCell(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: InkWell(
                        onTap: () {},
                        child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                SvgPicture.asset('assets/svgs/delete.svg'),
                                Expanded(
                                    child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text('حذف',
                                      style: TextStyles.titleMediumDark(context)
                                          .copyWith(color: Colors.red)),
                                ))
                              ],
                            )),
                      ),
                    )),
                  ],
                ),
              )),
        ),
      ],
    );
  }
}
