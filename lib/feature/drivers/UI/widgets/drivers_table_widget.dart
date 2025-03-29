import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/Theming/styles.dart';
import '../../../../core/wedgits/person_add_dialog.dart';

class DriversTableWidget extends StatefulWidget {
  const DriversTableWidget({
    super.key,
  });

  @override
  State<DriversTableWidget> createState() => _DriversTableWidgetState();
}

class _DriversTableWidgetState extends State<DriversTableWidget> {
  bool _isAllChecked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          columnWidths: const <int, TableColumnWidth>{
            0: FixedColumnWidth(50),
            1: FixedColumnWidth(180),
            2: FlexColumnWidth(),
            3: FixedColumnWidth(150),
            4: FixedColumnWidth(120),
            5: FixedColumnWidth(120),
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
                      child: Text(
                        'إسم المندوب',
                        style: TextStyles.tableHeader(context),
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
                    'إستخراج كشف حساب',
                    style: TextStyles.titleMediumDark(context).copyWith(
                        color: ColorManager.mainWhite,
                        decoration: TextDecoration.underline,
                        decorationColor: ColorManager.mainWhite,
                        decorationStyle: TextDecorationStyle.solid),
                  ),
                ),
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
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text('تعديل',
                              style: TextStyles.titleMediumDark(context)
                                  .copyWith(color: ColorManager.mainWhite)),
                        ))
                      ],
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
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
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
        Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const <int, TableColumnWidth>{
              0: FixedColumnWidth(50),
              1: FixedColumnWidth(180),
              2: FlexColumnWidth(),
              3: FixedColumnWidth(150),
              4: FixedColumnWidth(120),
              5: FixedColumnWidth(120),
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
                            style: TextStyles.titleLargeDark(context).copyWith(
                                color: ColorManager.subTitleColor,
                                fontWeight: FontWeight.bold))),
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
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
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
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'إستخراج كشف',
                            style: TextStyles.titleMediumDark(context).copyWith(
                                color: ColorManager.mainGreen,
                                decoration: TextDecoration.underline,
                                decorationColor: ColorManager.mainGreen,
                                decorationStyle: TextDecorationStyle.solid),
                          ),
                        ),
                      ),
                    ),
                  )),
                  TableCell(
                      child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                        backgroundColor: ColorManager.mainWhite,
                                        content: IntrinsicHeight(
                                            child: IntrinsicWidth(
                                                child: PersonAddDialog(
                                          isTrader: false,
                                          isEditing: true,
                                          id: -1,
                                          name: 'هبة عبد الله محمد محمد محمد',
                                        ))));
                                  });
                            },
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
                                      style: TextStyles.titleMediumDark(context)
                                          .copyWith(
                                              color:
                                                  ColorManager.subTitleColor),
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
                      onTap: () {
                        MainClass.showDeleteMessageDialog(
                                context,
                                true,
                                'هل متأكد أنك تريد حذف هبه عبدالله؟',
                                'سيتم فقدان جميع بياناته المتعلقة بالطلبات والتقارير، ولا يمكن التراجع عن هذه العملية')
                            .then(
                          (value) {
                            if (value == true) {
                              MainClass.showMessageSnack(
                                  context,
                                  'تم الحذف بنجاح',
                                  Colors.green,
                                  ColorManager.mainWhite);
                            }
                          },
                        );
                      },
                      child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/svgs/delete.svg'),
                              Expanded(
                                  child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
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
      ],
    );
  }
}
