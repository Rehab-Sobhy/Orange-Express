import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_net_table_widget.dart';
import 'package:Orange_Express/feature/drivers/logic/cubit/drivers_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../../bill_add/logic/cubit/bill_add_cubit.dart';
import '../../bill_pays/data/models/bill_pays_response.dart';
import '../../bill_pays/logic/states/bill_pays_states.dart';
import '../../traders/logic/cubit/traders_cubit.dart';

class BillNetPage extends StatefulWidget {
  bool? isDriver;
  BillNetPage({super.key, required this.isDriver});
  @override
  State<BillNetPage> createState() => _BillNetPageState();
}

class _BillNetPageState extends State<BillNetPage> {
  String? _status = 'الكل';

  bool _traderSelected = false;

  @override
  void initState() {
    var cubit = context.read<BillPaysCubit>();

    super.initState();
    setState(() {
      MainClass.perPage = 10;
      MainClass.currGettingpage = 1;

      cubit.clearFilters(context);
      cubit.fromNet = true;

      cubit.getBillPays(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BillPaysCubit, BillPaysStates>(
      builder: (context, state) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IntrinsicHeight(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                            child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IntrinsicWidth(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                    (widget.isDriver!)
                                        ? 'مستخـــلص المندوبين'
                                        : 'مستخـــلص التجــــار',
                                    style: TextStyles.tableHeader(context)),
                              ),
                            ),
                            //Spacer(),
                            // IntrinsicWidth(
                            //   child: Row(
                            //     children: [
                            //       Switch(
                            //           value: cubit.isTrader,
                            //           onChanged: (value) =>
                            //               cubit.changeIsTrader(value)),
                            //       SizedBox(
                            //         width: 50.w,
                            //         child: Text(
                            //             (cubit.isTrader)
                            //                 ? 'المندوبين'
                            //                 : 'التجار',
                            //             style: TextStyles.tableHeader(context)),
                            //       ),
                            //     ],
                            //   ),
                            // ),
                            IntrinsicWidth(
                              child: Row(
                                children: [
                                  Switch(
                                      value: context
                                          .read<BillPaysCubit>()
                                          .isNotToday,
                                      onChanged: (value) => context
                                          .read<BillPaysCubit>()
                                          .changeIsToday(value)),
                                  SizedBox(
                                    width: 50.w,
                                    child: Text(
                                        (context
                                                .read<BillPaysCubit>()
                                                .isNotToday)
                                            ? 'فترة'
                                            : 'اليوم',
                                        style: TextStyles.tableHeader(context)),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Visibility(
                              visible: !widget.isDriver!,
                              child: Expanded(
                                flex: 3,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0, vertical: 4.0),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8.0),
                                    border: Border.all(
                                        color: ColorManager.mainGreen),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      InkWell(
                                        onTap: () => context
                                            .read<BillPaysCubit>()
                                            .changeIsFinishedFilter(
                                                context, -1),
                                        child: Row(
                                          children: [
                                            Radio(
                                                activeColor: context
                                                            .read<
                                                                BillPaysCubit>()
                                                            .isFinishedFilter ==
                                                        -1
                                                    ? ColorManager.mainGreen
                                                    : ColorManager.mainBlack,
                                                value: -1,
                                                groupValue: context
                                                    .read<BillPaysCubit>()
                                                    .isFinishedFilter,
                                                onChanged: (value) {
                                                  var cubit = context
                                                      .read<BillPaysCubit>();
                                                  cubit.selectAll = false;
                                                  cubit.changeIsFinishedFilter(
                                                      context, value as int?);
                                                }),
                                            Text('الكل',
                                                style: TextStyles.tableHeader(
                                                        context)
                                                    .copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  color: context
                                                              .read<
                                                                  BillPaysCubit>()
                                                              .isFinishedFilter ==
                                                          -1
                                                      ? ColorManager.mainGreen
                                                      : ColorManager.mainBlack,
                                                )),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: InkWell(
                                          onTap: () {
                                            var cubit =
                                                context.read<BillPaysCubit>();
                                            cubit.selectAll = false;

                                            cubit.changeIsFinishedFilter(
                                                context, 1);
                                          },
                                          child: Row(children: [
                                            Radio(
                                                activeColor: context
                                                            .read<
                                                                BillPaysCubit>()
                                                            .isFinishedFilter ==
                                                        1
                                                    ? ColorManager.mainGreen
                                                    : ColorManager.mainBlack,
                                                value: 1,
                                                groupValue: context
                                                    .read<BillPaysCubit>()
                                                    .isFinishedFilter,
                                                onChanged: (value) => context
                                                    .read<BillPaysCubit>()
                                                    .changeIsFinishedFilter(
                                                        context,
                                                        value as int?)),
                                            Text('خالص',
                                                style: TextStyles.tableHeader(
                                                        context)
                                                    .copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  color: context
                                                              .read<
                                                                  BillPaysCubit>()
                                                              .isFinishedFilter ==
                                                          1
                                                      ? ColorManager.mainGreen
                                                      : ColorManager.mainBlack,
                                                )),
                                          ]),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          var cubit =
                                              context.read<BillPaysCubit>();
                                          cubit.selectAll = false;

                                          cubit.changeIsFinishedFilter(
                                              context, 0);
                                        },
                                        child: Row(children: [
                                          Radio(
                                              activeColor: context
                                                          .read<BillPaysCubit>()
                                                          .isFinishedFilter ==
                                                      0
                                                  ? ColorManager.mainGreen
                                                  : ColorManager.mainBlack,
                                              value: 0,
                                              groupValue: context
                                                  .read<BillPaysCubit>()
                                                  .isFinishedFilter,
                                              onChanged: (value) => context
                                                  .read<BillPaysCubit>()
                                                  .changeIsFinishedFilter(
                                                      context, value as int?)),
                                          Text('غير خالص',
                                              style: TextStyles.tableHeader(
                                                      context)
                                                  .copyWith(
                                                fontWeight: FontWeight.w700,
                                                color: context
                                                            .read<
                                                                BillPaysCubit>()
                                                            .isFinishedFilter ==
                                                        0
                                                    ? ColorManager.mainGreen
                                                    : ColorManager.mainBlack,
                                              )),
                                        ]),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        )),
                        _traderSelected
                            ? spacingHorizontal(2.w)
                            : SizedBox.shrink(),
                        Visibility(
                          visible: _traderSelected,
                          child: TextButton.icon(
                            icon: BlocBuilder<BillPaysCubit, BillPaysStates>(
                              builder: (context, state) => state
                                      is BillPaysStatesLoading
                                  ? const CircularProgressIndicator()
                                  : SvgPicture.asset('assets/svgs/export.svg',
                                      width: 25.w, height: 25.h),
                            ),
                            label: FittedBox(
                                child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text('إصدار'),
                            )),
                            style: TextButton.styleFrom(
                              textStyle: TextStyles.titleLargeLight(context),
                              minimumSize: Size(40.w, 40.h),
                              elevation: 3,
                              shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(8)),
                              ),
                              shadowColor: ColorManager.mainGreen,
                              foregroundColor: ColorManager.mainWhite,
                              backgroundColor: ColorManager.mainGreen,
                            ),
                            onPressed: () {
                              if (widget.isDriver!) {
                                context.read<BillPaysCubit>().exportDriverBills(
                                    context,
                                    response: context
                                            .read<BillPaysCubit>()
                                            .billpaysResponse ??
                                        BillPaysResponse());
                                return;
                              }
                              context.read<BillPaysCubit>().exportBillNets(
                                  context,
                                  response: context
                                          .read<BillPaysCubit>()
                                          .billpaysResponse ??
                                      BillPaysResponse());
                            },
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: IntrinsicHeight(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: InkWell(
                                            onTap: () async {
                                              var cubitPays =
                                                  context.read<BillPaysCubit>();
                                              var cubitDrivers =
                                                  context.read<DriversCubit>();
                                              var cubitBillAdd =
                                                  context.read<BillAddCubit>();
                                              var cubitTraders =
                                                  context.read<TradersCubit>();

                                              if (widget.isDriver!) {
                                                await cubitDrivers
                                                    .getDrivers(context, 0, '')
                                                    .then((value) async {
                                                  await cubitBillAdd
                                                      .showSearchDialog(
                                                    context,
                                                    1,
                                                    value.data!.data!,
                                                  )
                                                      .then((value) {
                                                    setState(() {
                                                      _traderSelected =
                                                          cubitBillAdd
                                                                  .driverId! >
                                                              0;
                                                      cubitPays
                                                              .currentDriverId =
                                                          cubitBillAdd
                                                              .driverId!;
                                                    });
                                                  });
                                                });
                                              } else {
                                                await cubitTraders
                                                    .getTraders(context, 0, '')
                                                    .then((value) async {
                                                  await cubitBillAdd
                                                      .showSearchDialog(
                                                    context,
                                                    (widget.isDriver!) ? 1 : 0,
                                                    value.data!.data!,
                                                  )
                                                      .then((value) {
                                                    setState(() {
                                                      _traderSelected =
                                                          cubitBillAdd
                                                                  .vendorId! >
                                                              0;
                                                      cubitPays
                                                              .currentVendorId =
                                                          cubitBillAdd
                                                              .vendorId!;
                                                    });
                                                  });
                                                });
                                              }
                                              MainClass.perPage = 0;
                                              MainClass.currGettingpage = 0;
                                              cubitPays.isTrader =
                                                  !widget.isDriver!;
                                              cubitPays.getBillPays(
                                                context,
                                              );
                                            },
                                            child: AppFormTextField(
                                                onSubmit: (value) {},
                                                controller: (widget.isDriver!)
                                                    ? context
                                                        .read<BillAddCubit>()
                                                        .driverNameTextController
                                                    : context
                                                        .read<BillAddCubit>()
                                                        .vendorTextController,
                                                enabled: false,
                                                onChanged: (value) {},
                                                validator: (value) => widget
                                                        .isDriver!
                                                    ? 'حدد المندوب'
                                                    : 'حدد التاجر',
                                                contentPadding: EdgeInsets
                                                    .symmetric(
                                                        horizontal: 4.w,
                                                        vertical: 16.h),
                                                hintStyle:
                                                    TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                  color: ColorManager
                                                      .subTitleColor,
                                                ),
                                                hintText: widget.isDriver!
                                                    ? 'حدد المندوب'
                                                    : 'حدد التاجر',
                                                inputStyle:
                                                    TextStyles.titleLargeDark(
                                                            context)
                                                        .copyWith(
                                                  color: ColorManager.mainBlack,
                                                ),
                                                suffixIcon: Icon(
                                                  Icons.keyboard_arrow_down,
                                                  color: ColorManager
                                                      .subTitleColor,
                                                  size: 12.sp,
                                                ))),
                                      )),
                                  // تواريخ الفلترة
                                  Visibility(
                                    visible: context
                                        .read<BillPaysCubit>()
                                        .isNotToday,
                                    child: Expanded(
                                        child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: InkWell(
                                          onTap: () {
                                            showDatePicker(
                                                    builder: (context, child) =>
                                                        Theme(
                                                          data:
                                                              ThemeData.dark(),
                                                          child: child!,
                                                        ),
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    context: context,
                                                    firstDate: DateTime(2000),
                                                    lastDate: DateTime(2300),
                                                    initialDate: DateTime.now())
                                                .then((value) {
                                              context
                                                      .read<BillPaysCubit>()
                                                      .currentNetFromDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              // context
                                              //         .read<BillPaysCubit>()
                                              //         .currentNetToDateController
                                              //         .text =
                                              //     value
                                              //         .toString()
                                              //         .substring(0, 10);

                                              MainClass.perPage = 0;
                                              MainClass.currGettingpage = 1;

                                              context
                                                  .read<BillPaysCubit>()
                                                  .getBillPays(
                                                    context,
                                                  );
                                            });
                                          },
                                          child: AppFormTextField(
                                              onSubmit: (value) {},
                                              onChanged: (value) {},
                                              controller: context
                                                  .read<BillPaysCubit>()
                                                  .currentNetFromDateController,
                                              enabled: false,
                                              validator: (value) =>
                                                  value!.isEmpty
                                                      ? 'ادخل التاريخ'
                                                      : null,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 4.w,
                                                      vertical: 16.h),
                                              hintStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color:
                                                    ColorManager.subTitleColor,
                                              ),
                                              hintText: 'YYYY/MM/DD',
                                              inputStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color: ColorManager.mainBlack,
                                              ))),
                                    )),
                                  ),
                                  Visibility(
                                    visible: context
                                        .read<BillPaysCubit>()
                                        .isNotToday,
                                    child: Expanded(
                                        child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: InkWell(
                                          onTap: () {
                                            showDatePicker(
                                                    builder: (context, child) =>
                                                        Theme(
                                                          data:
                                                              ThemeData.dark(),
                                                          child: child!,
                                                        ),
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    context: context,
                                                    firstDate: DateTime(2000),
                                                    lastDate: DateTime(2300),
                                                    initialDate: DateTime.now())
                                                .then((value) {
                                              context
                                                      .read<BillPaysCubit>()
                                                      .currentNetToDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);

                                              MainClass.perPage = 0;
                                              MainClass.currGettingpage = 1;

                                              context
                                                  .read<BillPaysCubit>()
                                                  .getBillPays(
                                                    context,
                                                  );
                                            });
                                          },
                                          child: AppFormTextField(
                                              onSubmit: (value) {},
                                              onChanged: (value) {},
                                              controller: context
                                                  .read<BillPaysCubit>()
                                                  .currentNetToDateController,
                                              enabled: false,
                                              validator: (value) =>
                                                  value!.isEmpty
                                                      ? 'ادخل التاريخ'
                                                      : null,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 4.w,
                                                      vertical: 16.h),
                                              hintStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color:
                                                    ColorManager.subTitleColor,
                                              ),
                                              hintText: 'YYYY/MM/DD',
                                              inputStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color: ColorManager.mainBlack,
                                              ))),
                                    )),
                                  ),
                                ],
                              ),
                            ),
                            DropdownMenu(
                              menuStyle: MenuStyle(
                                backgroundColor: WidgetStatePropertyAll<Color>(
                                  ColorManager.mainWhite,
                                ),
                              ),
                              initialSelection: 'الحالة : الكل',
                              onSelected: (value) => setState(() {
                                MainClass.currGettingpage = 1;
                                _status = 'الحالة : $value';
                                context.read<BillPaysCubit>().currStatus =
                                    _status!.contains("ALL")
                                        ? ''
                                        : context
                                            .read<BillPaysCubit>()
                                            .getStatusVal(value);
                                context
                                    .read<BillPaysCubit>()
                                    .getBillPays(context);
                              }),
                              width: 40.w,
                              enableSearch: true,
                              hintText: 'الحالة :$_status',
                              textStyle:
                                  TextStyles.titleMediumDark(context).copyWith(
                                color: ColorManager.mainBlack,
                              ),
                              trailingIcon: const Icon(
                                Icons.arrow_drop_down,
                                color: ColorManager.subTitleColor,
                                size: 25,
                              ),
                              inputDecorationTheme: InputDecorationTheme(
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 2.w,
                                  vertical: 1.h,
                                ),
                                filled: true,
                                fillColor: ColorManager.mainWhite,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(
                                      color: ColorManager.subTitleColor),
                                ),
                              ),
                              dropdownMenuEntries: [
                                DropdownMenuEntry<String>(
                                    label: 'الكل',
                                    value: 'ALL',
                                    leadingIcon: Checkbox(
                                        activeColor: ColorManager.mainGreen,
                                        value: _status!.contains('الكل'),
                                        onChanged: (value) {
                                          setState(() {
                                            _status = 'الكل';
                                          });
                                        })),
                                DropdownMenuEntry(
                                    label: 'إنتظار',
                                    value: 'إنتظار',
                                    leadingIcon: Checkbox(
                                        activeColor: ColorManager.mainGreen,
                                        value: _status!.contains('إنتظار'),
                                        onChanged: (value) {
                                          setState(() {
                                            _status = 'إنتظار';
                                          });
                                        })),
                                DropdownMenuEntry(
                                    value: 'مستلمة',
                                    label: 'مستلمة',
                                    leadingIcon: Checkbox(
                                        activeColor: ColorManager.mainGreen,
                                        value: _status!.contains('مستلمة'),
                                        onChanged: (value) {
                                          setState(() {
                                            _status = 'مستلمة';
                                          });
                                        })),
                                DropdownMenuEntry(
                                    label: 'مؤجلة',
                                    value: 'مؤجلة',
                                    leadingIcon: Checkbox(
                                        activeColor: ColorManager.mainGreen,
                                        value: _status!.contains('مؤجلة'),
                                        onChanged: (value) {
                                          setState(() {
                                            _status = 'مؤجلة';
                                          });
                                        })),
                                DropdownMenuEntry(
                                    label: 'ملغاه',
                                    value: 'ملغاه',
                                    leadingIcon: Checkbox(
                                        activeColor: ColorManager.mainGreen,
                                        value: _status!.contains('ملغاه'),
                                        onChanged: (value) {
                                          setState(() {
                                            _status = 'ملغاه';
                                          });
                                        })),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: context.read<BillPaysCubit>().isFinishedFilter != -1 &&
                    _traderSelected &&
                    context
                        .read<BillPaysCubit>()
                        .billpaysResponse!
                        .data!
                        .isNotEmpty,
                child: Row(children: [
                  InkWell(
                    onTap: () {
                      var cubit = context.read<BillPaysCubit>();

                      cubit.selectAll = !cubit.selectAll;
                      setState(() {
                        cubit.checkedItems = [];
                        cubit.getBillPays(context).then((value) {
                          if (cubit.selectAll) {
                            value.data!.forEach((element) {
                              if (element.vedor_id == cubit.currentVendorId)
                                cubit.checkedItems.add(element.id!);
                            });
                          }
                        });
                      });
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Checkbox(
                            activeColor: ColorManager.darkOrange,
                            value: context.read<BillPaysCubit>().selectAll,
                            onChanged: (value) {},
                          ),
                        ),
                        Text('تحديد الكل',
                            style: TextStyles.tableHeader(context).copyWith(
                                color: context.read<BillPaysCubit>().selectAll
                                    ? ColorManager.darkOrange
                                    : ColorManager.mainBlack,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  Spacer(),
                  AppTextButton(
                      borderRadius: 8,
                      buttHeight: 50.h,
                      buttWidth: 50.w,
                      buttonText: FittedBox(
                        child: Text(
                          context.read<BillPaysCubit>().isFinishedFilter == 0
                              ? 'نقل إلى الخالص'
                              : 'نقل إلى الغير خالص',
                          style: TextStyles.tableHeader(context).copyWith(
                            color: ColorManager.mainWhite,
                          ),
                        ),
                      ),
                      onPressed: () async {
                        var cubit = context.read<BillPaysCubit>();
                        if (cubit.checkedItems.isEmpty) return;
                        await cubit.finishMultiBills(context).then((value) {
                          context.read<BillPaysCubit>().getBillPays(context);
                        });
                        cubit.checkedItems = [];
                      }),
                ]),
              ),
              spacingVertical(4.0.h),
              Expanded(
                child: BlocBuilder<BillPaysCubit, BillPaysStates>(
                  builder: (context, state) => state is BillPaysStatesLoading
                      ? const Center(child: CircularProgressIndicator())
                      : (state is BillPaysStatesError)
                          ? Center(child: Text(state.error))
                          : SingleChildScrollView(
                              child: ListView.builder(
                                physics: const BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: context
                                    .read<BillPaysCubit>()
                                    .billpaysResponse!
                                    .data!
                                    .length,
                                itemBuilder: ((context, index) =>
                                    IntrinsicHeight(
                                        child: BillNetTableWidget(
                                            isTrader: widget.isDriver!,
                                            index: index,
                                            item: context
                                                .read<BillPaysCubit>()
                                                .billpaysResponse!
                                                .data![index]))),
                              ),
                            ),
                ),
              )
            ]),
      ),
    );
  }
}
