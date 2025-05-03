import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_net_table_widget.dart';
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
  const BillNetPage({super.key});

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
      cubit.clearFilters(context);
      cubit.getBillPays(context, 0);
    });
  }

  @override
  Widget build(BuildContext context) {
    var cubitPay = context.read<BillPaysCubit>();
    var cubitAdd = context.read<BillAddCubit>();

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
                                child: Text('مستخلص الفاتورة',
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
                                      value: cubitPay.isNotToday,
                                      onChanged: (value) =>
                                          cubitPay.changeIsToday(value)),
                                  SizedBox(
                                    width: 50.w,
                                    child: Text(
                                        (cubitPay.isNotToday)
                                            ? 'فترة'
                                            : 'اليوم',
                                        style: TextStyles.tableHeader(context)),
                                  ),
                                ],
                              ),
                            )
                          ],
                        )),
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
                            label: const Text('إصدار'),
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
                              cubitPay.exportBillNets(context,
                                  response: cubitPay.billpaysResponse ??
                                      BillPaysResponse());
                            },
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SizedBox(
                        height: 40.h,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Visibility(
                                    visible: !cubitPay.isTrader,
                                    child: Expanded(
                                        flex: 2,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: InkWell(
                                              onTap: () {
                                                context
                                                    .read<TradersCubit>()
                                                    .getTraders(context, 0, '')
                                                    .then((value) async {
                                                  await cubitAdd
                                                      .showSearchDialog(
                                                    context,
                                                    'التجار',
                                                    value.data!.data!,
                                                  )
                                                      .then((value) {
                                                    setState(() {
                                                      _traderSelected =
                                                          cubitAdd.vendorId! >
                                                              0;
                                                      cubitPay.currentVendorId =
                                                          cubitAdd.vendorId!;
                                                    });
                                                    MainClass.perPage = 0;
                                                    cubitPay.getBillPays(
                                                        context, 0);
                                                  });
                                                });
                                              },
                                              child: AppFormTextField(
                                                  controller: context
                                                      .read<BillAddCubit>()
                                                      .vendorTextController,
                                                  enabled: false,
                                                  onChanged: (value) {},
                                                  validator: (value) =>
                                                      value!.isEmpty
                                                          ? 'حدد التاجر'
                                                          : null,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                          horizontal: 4.w,
                                                          vertical: 16.h),
                                                  hintStyle:
                                                      TextStyles.titleLargeDark(
                                                              context)
                                                          .copyWith(
                                                    color: ColorManager
                                                        .subTitleColor,
                                                  ),
                                                  hintText: 'حدد التاجر',
                                                  inputStyle:
                                                      TextStyles.titleLargeDark(
                                                              context)
                                                          .copyWith(
                                                    color:
                                                        ColorManager.mainBlack,
                                                  ),
                                                  suffixIcon: Icon(
                                                    Icons.keyboard_arrow_down,
                                                    color: ColorManager
                                                        .subTitleColor,
                                                    size: 12.sp,
                                                  ))),
                                        )),
                                  ),
                                  Visibility(
                                    visible: cubitPay.isNotToday,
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
                                              cubitPay.currentFromDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              cubitPay.currentToDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              cubitPay.fromDate =
                                                  DateTime.parse(cubitPay
                                                      .currentFromDateController
                                                      .text);
                                              cubitPay.toDate = DateTime.parse(
                                                  cubitPay
                                                      .currentToDateController
                                                      .text);
                                              MainClass.perPage = 0;
                                              cubitPay.getBillPays(context, 0);
                                            });
                                          },
                                          child: AppFormTextField(
                                              onChanged: (value) {},
                                              controller: cubitPay
                                                  .currentFromDateController,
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
                                    visible: cubitPay.isNotToday,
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
                                              cubitPay.currentToDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              cubitPay.toDate = DateTime.parse(
                                                  cubitPay
                                                      .currentToDateController
                                                      .text);
                                              MainClass.perPage = 0;
                                              cubitPay.getBillPays(context, 0);
                                            });
                                          },
                                          child: AppFormTextField(
                                              onChanged: (value) {},
                                              controller: cubitPay
                                                  .currentToDateController,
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
                                  )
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
                                _status = 'الحالة : $value';
                                cubitPay.currStatus = _status!.contains("ALL")
                                    ? ''
                                    : cubitPay.getStatusVal(value);
                                cubitPay.getBillPays(context, 0);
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
                                itemCount:
                                    cubitPay.billpaysResponse!.data!.length,
                                itemBuilder: ((context, index) =>
                                    IntrinsicHeight(
                                        child: BillNetTableWidget(
                                            index: index,
                                            item: cubitPay.billpaysResponse!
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
