import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/drivers/data/models/driver_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/Theming/styles.dart';
import '../../../../core/wedgits/person_edit_dialog.dart';
import '../../logic/cubit/drivers_cubit.dart';

class DriversTableWidget extends StatefulWidget {
  final DriverResponse? driversResponse;
  const DriversTableWidget({
    super.key,
    required this.driversResponse,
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
            3: FixedColumnWidth(180),
            4: FixedColumnWidth(130),
            5: FixedColumnWidth(130),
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
                  child: Text('الرقم التعريفي',
                      textAlign: TextAlign.center,
                      style: TextStyles.tableHeader(context))),
              TableCell(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  'إسم المندوب',
                  textAlign: TextAlign.center,
                  style: TextStyles.tableHeader(context),
                ),
              )),
              TableCell(
                  child: Text(
                'رقم الهاتف',
                textAlign: TextAlign.center,
                style: TextStyles.tableHeader(context)
                    .copyWith(color: ColorManager.mainWhite),
              )),
              TableCell(child: SizedBox()),
              TableCell(child: SizedBox()),
            ])
          ],
        ),
        Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const <int, TableColumnWidth>{
              0: FixedColumnWidth(50),
              1: FixedColumnWidth(180),
              2: FlexColumnWidth(),
              3: FixedColumnWidth(180),
              4: FixedColumnWidth(130),
              5: FixedColumnWidth(130),
            },
            border: TableBorder.all(
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10.r),
                    bottomRight: Radius.circular(10.r)),
                color: ColorManager.mainOffWhite,
                width: 1,
                style: BorderStyle.solid),
            children: List.generate(
              widget.driversResponse == null
                  ? 0
                  : context
                      .read<DriversCubit>()
                      .driversResponse!
                      .data!
                      .data!
                      .length,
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
                        child: Text('${index + 1}',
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
                          child: Text(
                              widget
                                  .driversResponse!.data!.data![index].name![0]
                                  .substring(0, 1),
                              style: TextStyles.titleMediumLight(context)),
                        ),
                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            widget.driversResponse!.data!.data![index].name!,
                            style: TextStyles.titleLargeDark(context)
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
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (context) => DatePickerDialog(
                                    cancelText: 'اغلاق',
                                    confirmText: 'تاكيد',
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime(3000),
                                  )).then((value) {
                            if (value != null) {
                              var cubit = context.read<BillPaysCubit>();
                              cubit.currentDriverId = widget
                                  .driversResponse!.data!.data![index].id!;
                              cubit.currentDriverName = widget
                                  .driversResponse!.data!.data![index].name!;
                              cubit.currentToDateController.text =
                                  value.toString().substring(0, 10);

                              cubit.currentFromDateController.text =
                                  value.toString().substring(0, 10);
                              cubit.getDriverBills(
                                context,
                              );
                            }
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'كشف الحركة',
                            style: TextStyles.titleLargeDark(context).copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: ColorManager.mainGreen,
                              //decorationStyle: TextDecorationStyle.solid
                            ),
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
                                                child: PersonEditDialog(
                                          isTrader: false,
                                          isEditing: true,
                                          id: widget.driversResponse!.data!
                                              .data![index].id!,
                                          name: widget.driversResponse!.data!
                                              .data![index].name!,
                                          phone: widget.driversResponse!.data!
                                              .data![index].phone!,
                                          pass: '',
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
                                              fontWeight: FontWeight.bold,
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
                                'هل متأكد أنك تريد حذف ${widget.driversResponse!.data!.data![index].name}؟',
                                'سيتم فقدان جميع بياناته المتعلقة بالطلبات والتقارير، ولا يمكن التراجع عن هذه العملية')
                            .then(
                          (value) {
                            if (value == true) {
                              var cubit = context.read<DriversCubit>();
                              cubit
                                  .deleteDriver(context,
                                      id: widget.driversResponse!.data!
                                          .data![index].id!)
                                  .then((value) {
                                if (value == true) {
                                  cubit.getDrivers(context, 1, '');
                                  MainClass.showMessageSnack(
                                      context,
                                      'تم الحذف بنجاح',
                                      Colors.green,
                                      ColorManager.mainWhite);
                                }
                              });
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
                                        .copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.red)),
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
