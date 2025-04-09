import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/feature/traders/data/models/traders_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/Theming/styles.dart';
import '../../../../core/helpers/main_class.dart';
import '../../../../core/wedgits/person_edit_dialog.dart';
import '../../logic/cubit/traders_cubit.dart';

class TradersTableWidget extends StatefulWidget {
  final TradersResponse? tradersResponse;
  const TradersTableWidget({
    super.key,
    required this.tradersResponse,
  });

  @override
  State<TradersTableWidget> createState() => _TradersTableWidgetState();
}

class _TradersTableWidgetState extends State<TradersTableWidget> {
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
            3: FlexColumnWidth(),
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
                'رقم الهاتف',
                textAlign: TextAlign.center,
                style: TextStyles.tableHeader(context),
              )),
              TableCell(child: SizedBox.shrink()),
              TableCell(child: SizedBox.shrink()),
            ])
          ],
        ),
        Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const <int, TableColumnWidth>{
              0: FixedColumnWidth(50),
              1: FixedColumnWidth(180),
              2: FlexColumnWidth(),
              3: FlexColumnWidth(),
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
              widget.tradersResponse == null
                  ? 0
                  : widget.tradersResponse!.data!.data!.length,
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
                            '${widget.tradersResponse!.data!.data![index].id!}',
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
                              widget.tradersResponse!.data!.data![index].name!
                                  .substring(0, 1),
                              style: TextStyles.titleMediumLight(context)),
                        ),
                        Expanded(
                            child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            widget.tradersResponse!.data!.data![index].name!,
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
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            widget.tradersResponse!.data!.data![index].phone!,
                            style: TextStyles.titleLargeDark(context)
                                .copyWith(color: ColorManager.subTitleColor),
                          ),
                        ),
                      ],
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
                                          isTrader: true,
                                          isEditing: true,
                                          id: widget.tradersResponse!.data!
                                              .data![index].id!,
                                          name: widget.tradersResponse!.data!
                                              .data![index].name!,
                                          phone: widget.tradersResponse!.data!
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
                        var cubit = context.read<TradersCubit>();
                        MainClass.showDeleteMessageDialog(
                                context,
                                true,
                                'هل متأكد أنك تريد حذف ${widget.tradersResponse!.data!.data![index].name}؟',
                                'سيتم فقدان جميع بياناته المتعلقة بالطلبات والتقارير، ولا يمكن التراجع عن هذه العملية')
                            .then((value) {
                          if (value == true) {
                            cubit
                                .deleteTrader(context,
                                    id: widget.tradersResponse!.data!
                                        .data![index].id!)
                                .then((value) {
                              if (value == true) {
                                cubit.getTraders(context, 0, '');
                                MainClass.showMessageSnack(
                                    context,
                                    'تم الحذف بنجاح',
                                    Colors.green,
                                    ColorManager.mainWhite);
                              }
                            });
                          }
                        });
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
