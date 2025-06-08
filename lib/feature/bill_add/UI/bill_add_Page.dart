import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_line_widget.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../../../core/wedgits/app_form_text_field.dart';
import '../../bill_pays/logic/cubit/bill_pays_cubit.dart';
import '../../drivers/logic/cubit/drivers_cubit.dart';
import '../../traders/logic/cubit/traders_cubit.dart';
import '../data/models/bill_add_data.dart';
import '../logic/cubit/bill_add_cubit.dart';
import '../logic/state/bill_add_states.dart';

class BillAddPage extends StatefulWidget {
  const BillAddPage({
    super.key,
  });

  @override
  State<BillAddPage> createState() => _BillAddPageState();
}

class _BillAddPageState extends State<BillAddPage> {
  var cubit;
  late FocusNode _02_sentToFocus;
  late FocusNode _00_traderNamefocus;
  late FocusNode _01_cobonNumberFocus;
  late FocusNode _03_custPhoneFocus;
  late FocusNode _04_emaratFocus;
  late FocusNode _05_areaFocus;
  late FocusNode _06_orderFeesFocus;
  late FocusNode _07_deliveryFeesFocus;
  late FocusNode _08_deriveryNameFocus;
  late FocusNode _09_dateFocus;
  late FocusNode _10_notesFocus;

  @override
  void initState() {
    _02_sentToFocus = FocusNode();
    _00_traderNamefocus = FocusNode();
    _01_cobonNumberFocus = FocusNode();
    _03_custPhoneFocus = FocusNode();
    _04_emaratFocus = FocusNode();
    _05_areaFocus = FocusNode();
    _06_orderFeesFocus = FocusNode();
    _07_deliveryFeesFocus = FocusNode();
    _08_deriveryNameFocus = FocusNode();
    _09_dateFocus = FocusNode();
    _10_notesFocus = FocusNode();
    MainClass.perPage = 10;
    super.initState();
    cubit = context.read<BillAddCubit>();

    setState(() {
      if (MainClass.xNewBill) {
        cubit.clearForm(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 32.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: FittedBox(
                        child: Text(
                          'تسجيل فاتورة',
                          style: TextStyles.headlineSmallDark(context).copyWith(
                              color: ColorManager.mainBlack,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                  BlocBuilder<BillAddCubit, BillAddStates>(
                      builder: (context, state) {
                    return Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6.0),
                          height: 55.h,
                          width: 120.w,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(
                                width: 1,
                                color: ColorManager.mainGreen,
                              )),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: FittedBox(
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        cubit.totalTextController.text = '0';
                                        cubit.orderFeeTextController.text = '0';
                                        cubit.deliveryTextController.text = '';

                                        cubit.currPayType = 0;
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Radio(
                                            toggleable: true,
                                            activeColor:
                                                ColorManager.statusGreen,
                                            fillColor:
                                                WidgetStatePropertyAll<Color>(
                                              cubit.currPayType == 0
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            ),
                                            value: 0,
                                            groupValue: cubit.currPayType,
                                            onChanged: (value) {
                                              setState(() {
                                                cubit.totalTextController.text =
                                                    '0';
                                                cubit.orderFeeTextController
                                                    .text = '0';
                                                cubit.deliveryTextController
                                                    .text = '';

                                                cubit.currPayType = value;
                                              });
                                            }),
                                        Text('تحصيل',
                                            style: TextStyles.titleLargeDark(
                                                    context)
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: cubit.currPayType == 0
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: FittedBox(
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        cubit.totalTextController.text = '0';
                                        cubit.orderFeeTextController.text = '0';
                                        cubit.deliveryTextController.text = '';

                                        cubit.currPayType = 1;
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Radio(
                                            toggleable: true,
                                            activeColor:
                                                ColorManager.statusGreen,
                                            fillColor:
                                                WidgetStatePropertyAll<Color>(
                                              cubit.currPayType == 1
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            ),
                                            value: 1,
                                            groupValue: cubit.currPayType,
                                            onChanged: (value) {
                                              setState(() {
                                                cubit.totalTextController.text =
                                                    '0';
                                                cubit.orderFeeTextController
                                                    .text = '0';
                                                cubit.deliveryTextController
                                                    .text = '';

                                                cubit.currPayType = value;
                                              });
                                            }),
                                        Text('توصيل ع التاجر',
                                            style: TextStyles.titleLargeDark(
                                                    context)
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: cubit.currPayType == 1
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: FittedBox(
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        cubit.totalTextController.text = '0';
                                        cubit.orderFeeTextController.text = '0';
                                        cubit.deliveryTextController.text = '';

                                        cubit.currPayType = 2;
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Radio(
                                            toggleable: true,
                                            activeColor:
                                                ColorManager.statusGreen,
                                            fillColor:
                                                WidgetStatePropertyAll<Color>(
                                              cubit.currPayType == 2
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            ),
                                            value: 2,
                                            groupValue: cubit.currPayType,
                                            onChanged: (value) {
                                              setState(() {
                                                cubit.totalTextController.text =
                                                    '0';
                                                cubit.orderFeeTextController
                                                    .text = '0';
                                                cubit.deliveryTextController
                                                    .text = '';

                                                cubit.currPayType = value;
                                              });
                                            }),
                                        Text('توصيل ع العميل',
                                            style: TextStyles.titleLargeDark(
                                                    context)
                                                .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: cubit.currPayType == 2
                                                  ? ColorManager.statusGreen
                                                  : ColorManager.mainBlack,
                                            )),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: AppTextButton(
                              borderColor: ColorManager.statusRed,
                              backgroundColor: ColorManager.mainWhite,
                              borderRadius: 8,
                              buttWidth: 60.w,
                              buttHeight: 60.h,
                              buttonText: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/svgs/delete.svg',
                                    width: 20.w,
                                    height: 20.h,
                                    colorFilter: ColorFilter.mode(
                                        ColorManager.statusRed,
                                        BlendMode.srcIn),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0),
                                      child: Text(
                                        'حذف الطلبية',
                                        style:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                                    color:
                                                        ColorManager.statusRed),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              onPressed: () {
                                MainClass.showDeleteMessageDialog(
                                        context,
                                        true,
                                        MainClass.screenNames[3],
                                        'هل تريد بالفعل حذف الطلبية .. ؟')
                                    .then((value) {
                                  if (value) {
                                    context
                                        .read<BillAddCubit>()
                                        .deleteBill(context)
                                        .then((value) {
                                      if (value) {
                                        MainClass.currPageIndex = 3;
                                        MainClass.pageController.jumpToPage(3);
                                      }
                                    });
                                  }
                                });
                              }),
                        ),
                        DropdownMenu(
                          menuStyle: MenuStyle(
                            backgroundColor: WidgetStatePropertyAll<Color>(
                              ColorManager.mainWhite,
                            ),
                          ),
                          initialSelection: context
                              .read<BillPaysCubit>()
                              .getStatusText(context, MainClass.currBillState),
                          onSelected: (currBillState) async {
                            await MainClass.showDeleteMessageDialog(
                                    context,
                                    true,
                                    MainClass.screenNames[3],
                                    'هل تريد بالفعل تغيير حالة الطلبية .. ؟')
                                .then((value) async {
                              if (value) {
                                MainClass.currBillState =
                                    currBillState.toString();
                                await context
                                    .read<BillAddCubit>()
                                    .changeBillState(context)
                                    .then((value) {
                                  if (value) {
                                    MainClass.currPageIndex = 3;
                                    MainClass.pageController.jumpToPage(3);
                                  }
                                });
                              }
                            });
                          },
                          width: 40.w,
                          enableSearch: true,
                          hintText: MainClass.currBillState,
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
                              borderSide:
                                  BorderSide(color: ColorManager.subTitleColor),
                            ),
                          ),
                          dropdownMenuEntries: [
                            DropdownMenuEntry(
                                label: 'إنتظار',
                                value: 'إنتظار',
                                leadingIcon: Checkbox(
                                    activeColor: ColorManager.mainGreen,
                                    value: MainClass.currBillState
                                        .contains('إنتظار'),
                                    onChanged: (value) {
                                      setState(() {
                                        MainClass.currBillState = 'إنتظار';
                                      });
                                    })),
                            DropdownMenuEntry(
                                value: 'مستلمة',
                                label: 'مستلمة',
                                leadingIcon: Checkbox(
                                    activeColor: ColorManager.mainGreen,
                                    value: MainClass.currBillState
                                        .contains('مستلمة'),
                                    onChanged: (value) {
                                      setState(() {
                                        MainClass.currBillState = 'مستلمة';
                                      });
                                    })),
                            DropdownMenuEntry(
                                label: 'مؤجلة',
                                value: 'مؤجلة',
                                leadingIcon: Checkbox(
                                    activeColor: ColorManager.mainGreen,
                                    value: MainClass.currBillState
                                        .contains('مؤجلة'),
                                    onChanged: (value) {
                                      setState(() {
                                        MainClass.currBillState = 'مؤجلة';
                                      });
                                    })),
                            DropdownMenuEntry(
                                label: 'ملغاه',
                                value: 'ملغاه',
                                leadingIcon: Checkbox(
                                    activeColor: ColorManager.mainGreen,
                                    value: MainClass.currBillState
                                        .contains('ملغاه'),
                                    onChanged: (value) {
                                      setState(() {
                                        MainClass.currBillState = 'ملغاه';
                                      });
                                    })),
                          ],
                        ),
                      ],
                    );
                  })
                ],
              ),
            ),
            AppLine(
              height: 20.h,
              width: double.infinity,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: context.read<BillAddCubit>().billAddFormKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: 8,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              List emaratSearchList = [];

                              switch (index) {
                                case 0:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 8.0),
                                                    child: Text(
                                                      'اسم التاجر',
                                                      style: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      child: InkWell(
                                                          onTap: () {
                                                            context
                                                                .read<
                                                                    TradersCubit>()
                                                                .getTraders(
                                                                    context,
                                                                    1,
                                                                    '')
                                                                .then(
                                                                  (value) => context
                                                                      .read<
                                                                          BillAddCubit>()
                                                                      .showSearchDialog(
                                                                        context,
                                                                        0,
                                                                        value
                                                                            .data!
                                                                            .data!,
                                                                      ),
                                                                );

                                                            _01_cobonNumberFocus
                                                                .requestFocus();
                                                          },
                                                          child:
                                                              AppFormTextField(
                                                                  onSubmit: (p0) =>
                                                                      {},
                                                                  controller: context
                                                                      .read<
                                                                          BillAddCubit>()
                                                                      .vendorTextController,
                                                                  enabled:
                                                                      false,
                                                                  onChanged:
                                                                      (value) {},
                                                                  validator: (value) => value!
                                                                          .isEmpty
                                                                      ? 'ادخل اسم التاجر'
                                                                      : null,
                                                                  contentPadding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          4.w,
                                                                      vertical:
                                                                          16.h),
                                                                  hintStyle:
                                                                      TextStyles.titleLargeDark(
                                                                              context)
                                                                          .copyWith(
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                  ),
                                                                  hintText:
                                                                      'ادخل اسم التاجر',
                                                                  inputStyle: TextStyles
                                                                          .titleLargeDark(
                                                                              context)
                                                                      .copyWith(
                                                                    color: ColorManager
                                                                        .mainBlack,
                                                                  ),
                                                                  suffixIcon:
                                                                      Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down,
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                    size: 12.sp,
                                                                  ))))
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Focus(
                                              onKeyEvent: (node, event) {
                                                if (event.logicalKey ==
                                                        LogicalKeyboardKey
                                                            .enter ||
                                                    event.logicalKey ==
                                                        LogicalKeyboardKey
                                                            .tab) {
                                                  _02_sentToFocus
                                                      .requestFocus();
                                                  return KeyEventResult.handled;
                                                } else {
                                                  return KeyEventResult.ignored;
                                                }
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8.0,
                                                        vertical: 2),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 8.0),
                                                      child: Text(
                                                        'رقم الكوبون',
                                                        style: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                                color: ColorManager
                                                                    .subTitleColor,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                      ),
                                                    ),
                                                    Expanded(
                                                        child: AppFormTextField(
                                                      focus:
                                                          _01_cobonNumberFocus,
                                                      onSubmit: (value) {},
                                                      controller: context
                                                          .read<BillAddCubit>()
                                                          .cobonNumberTextController,
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color: ColorManager
                                                                .lightGrey,
                                                            width: 1.5),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color: ColorManager
                                                                .lightGrey,
                                                            width: 2.0),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      contentPadding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 4.w,
                                                              vertical: 16.h),
                                                      hintText:
                                                          'أدخل رقم الكوبون',
                                                      hintStyle: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                        color: ColorManager
                                                            .subTitleColor,
                                                      ),
                                                      inputStyle: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                        color: ColorManager
                                                            .mainBlack,
                                                      ),
                                                      validator: (value) {
                                                        if (value == null ||
                                                            value.isEmpty) {
                                                          return 'أدخل رقم الكوبون';
                                                        }
                                                        return null;
                                                      },
                                                      onChanged: (value) {},
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                case 1:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'المرسل إليه',
                                                    style: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                            color: ColorManager
                                                                .subTitleColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  Expanded(
                                                      child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: AppFormTextField(
                                                        focus: _02_sentToFocus,
                                                        onSubmit: (p0) => {
                                                              _03_custPhoneFocus
                                                                  .requestFocus()
                                                            },
                                                        controller: context
                                                            .read<
                                                                BillAddCubit>()
                                                            .recieverTextController,
                                                        hintStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        inputStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        contentPadding:
                                                            EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        5.w,
                                                                    vertical:
                                                                        16.h),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.r),
                                                          borderSide: BorderSide(
                                                              color: ColorManager
                                                                  .lightGrey,
                                                              width: 2.0),
                                                        ),
                                                        hintText:
                                                            'أدخل إسم المرسل إليه',
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'ادخل اسم المرسل إليه';
                                                          }
                                                        },
                                                        onChanged: (value) {}),
                                                  ))
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'رقم الهاتف',
                                                    style: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                            color: ColorManager
                                                                .subTitleColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  Expanded(
                                                      child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: AppFormTextField(
                                                        focus:
                                                            _03_custPhoneFocus,
                                                        onSubmit: (value) {
                                                          _04_emaratFocus
                                                              .requestFocus();
                                                        },
                                                        controller: context
                                                            .read<
                                                                BillAddCubit>()
                                                            .recieverPhoneTextController,
                                                        hintStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        inputStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        contentPadding:
                                                            EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        5.w,
                                                                    vertical:
                                                                        16.h),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.r),
                                                          borderSide: BorderSide(
                                                              color: ColorManager
                                                                  .lightGrey,
                                                              width: 2.0),
                                                        ),
                                                        hintText:
                                                            'أدخل رقم الهاتف',
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'ادخل رقم الهاتف';
                                                          }
                                                        },
                                                        onChanged: (value) {}),
                                                  ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                case 2:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 8.0),
                                                    child: Text(
                                                      'الإمارة',
                                                      style: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      child: InkWell(
                                                          onTap: () {
                                                            context
                                                                .read<
                                                                    BillAddCubit>()
                                                                .showSearchDialog(
                                                                    context,
                                                                    2,
                                                                    emaratSearchList);
                                                            _05_areaFocus
                                                                .requestFocus();
                                                          },
                                                          child:
                                                              AppFormTextField(
                                                                  focus:
                                                                      _04_emaratFocus,
                                                                  onSubmit:
                                                                      (value) {},
                                                                  controller: context
                                                                      .read<
                                                                          BillAddCubit>()
                                                                      .emaraTextController,
                                                                  enabled:
                                                                      false,
                                                                  onChanged:
                                                                      (value) {},
                                                                  validator: (value) => value!
                                                                          .isEmpty
                                                                      ? 'ادخل الإمارة'
                                                                      : null,
                                                                  contentPadding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          4.w,
                                                                      vertical:
                                                                          16.h),
                                                                  hintStyle:
                                                                      TextStyles.titleLargeDark(
                                                                              context)
                                                                          .copyWith(
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                  ),
                                                                  hintText:
                                                                      'ادخل الإمارة',
                                                                  inputStyle: TextStyles
                                                                          .titleLargeDark(
                                                                              context)
                                                                      .copyWith(
                                                                    color: ColorManager
                                                                        .mainBlack,
                                                                  ),
                                                                  suffixIcon:
                                                                      Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down,
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                    size: 12.sp,
                                                                  ))))
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 8.0),
                                                    child: Text(
                                                      'المنطقة',
                                                      style: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      child: AppFormTextField(
                                                    focus: _05_areaFocus,
                                                    onSubmit: (value) {},
                                                    controller: context
                                                        .read<BillAddCubit>()
                                                        .areaTextController,
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: ColorManager
                                                              .lightGrey,
                                                          width: 1.5),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: ColorManager
                                                              .lightGrey,
                                                          width: 2.0),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    contentPadding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 4.w,
                                                            vertical: 16.h),
                                                    hintText: 'أدخل المنطقة',
                                                    hintStyle: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                      color: ColorManager
                                                          .subTitleColor,
                                                    ),
                                                    inputStyle: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                      color: ColorManager
                                                          .mainBlack,
                                                    ),
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return 'ادخل المنطقة';
                                                      }
                                                      return null;
                                                    },
                                                    onChanged: (value) {},
                                                  ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                case 3:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          BlocBuilder<BillAddCubit,
                                                  BillAddStates>(
                                              builder: (context, state) {
                                            return Expanded(
                                              flex: 2,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8.0,
                                                        vertical: 2),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'رسوم الطلبية',
                                                      style: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                    ),
                                                    Expanded(
                                                        child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 8.0),
                                                      child: AppFormTextField(
                                                          focus:
                                                              _06_orderFeesFocus,
                                                          onSubmit: (value) {},
                                                          enabled: context
                                                                  .read<
                                                                      BillAddCubit>()
                                                                  .currPayType ==
                                                              0,
                                                          controller: context
                                                              .read<
                                                                  BillAddCubit>()
                                                              .orderFeeTextController,
                                                          hintStyle:
                                                              TextStyles
                                                                      .titleLargeDark(
                                                                          context)
                                                                  .copyWith(
                                                            color: ColorManager
                                                                .mediumGrey,
                                                          ),
                                                          inputStyle:
                                                              TextStyles
                                                                      .titleLargeDark(
                                                                          context)
                                                                  .copyWith(
                                                            color: ColorManager
                                                                .mediumGrey,
                                                          ),
                                                          contentPadding:
                                                              EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          5.w,
                                                                      vertical:
                                                                          16.h),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8.r),
                                                            borderSide: BorderSide(
                                                                color: ColorManager
                                                                    .lightGrey,
                                                                width: 2.0),
                                                          ),
                                                          hintText:
                                                              'أدخل رسوم الطلبية',
                                                          keyboardType:
                                                              TextInputType
                                                                  .number,
                                                          validator: (value) {
                                                            if (value!
                                                                .isEmpty) {
                                                              return 'ادخل رسوم الطلبية';
                                                            }
                                                          },
                                                          onChanged: (value) {
                                                            context
                                                                .read<
                                                                    BillAddCubit>()
                                                                .countCost();
                                                          }),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            );
                                          }),
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'رسوم التوصيل',
                                                    style: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                            color: ColorManager
                                                                .subTitleColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  Expanded(
                                                      child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: AppFormTextField(
                                                        focus:
                                                            _07_deliveryFeesFocus,
                                                        onSubmit: (value) {},
                                                        controller: context
                                                            .read<
                                                                BillAddCubit>()
                                                            .deliveryTextController,
                                                        hintStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        inputStyle: TextStyles
                                                                .titleLargeDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mediumGrey,
                                                        ),
                                                        contentPadding:
                                                            EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        5.w,
                                                                    vertical:
                                                                        16.h),
                                                        enabledBorder:
                                                            OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      8.r),
                                                          borderSide: BorderSide(
                                                              color: ColorManager
                                                                  .lightGrey,
                                                              width: 2.0),
                                                        ),
                                                        hintText:
                                                            'أدخل رسوم التوصيل',
                                                        validator: (value) {
                                                          if (value!.isEmpty) {
                                                            return 'ادخل رسوم التوصيل';
                                                          }
                                                        },
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (value) {
                                                          context
                                                              .read<
                                                                  BillAddCubit>()
                                                              .countCost();
                                                        }),
                                                  ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                case 4:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 8.0),
                                                    child: Text(
                                                      'اسم المندوب',
                                                      style: TextStyles
                                                              .titleLargeDark(
                                                                  context)
                                                          .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      child: InkWell(
                                                          onTap: () {
                                                            context
                                                                .read<
                                                                    DriversCubit>()
                                                                .getDrivers(
                                                                    context,
                                                                    0,
                                                                    '')
                                                                .then(
                                                                  (value) => context
                                                                      .read<
                                                                          BillAddCubit>()
                                                                      .showSearchDialog(
                                                                        context,
                                                                        1,
                                                                        value
                                                                            .data!
                                                                            .data!,
                                                                      ),
                                                                );
                                                            _09_dateFocus
                                                                .requestFocus();
                                                          },
                                                          child:
                                                              AppFormTextField(
                                                                  focus:
                                                                      _08_deriveryNameFocus,
                                                                  onSubmit:
                                                                      (value) {},
                                                                  controller: context
                                                                      .read<
                                                                          BillAddCubit>()
                                                                      .driverNameTextController,
                                                                  enabled:
                                                                      false,
                                                                  onChanged:
                                                                      (value) {},
                                                                  validator: (value) => value!
                                                                          .isEmpty
                                                                      ? 'ادخل اسم المندوب'
                                                                      : null,
                                                                  contentPadding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          4.w,
                                                                      vertical:
                                                                          16.h),
                                                                  hintStyle:
                                                                      TextStyles.titleLargeDark(
                                                                              context)
                                                                          .copyWith(
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                  ),
                                                                  hintText:
                                                                      'ادخل اسم المندوب',
                                                                  inputStyle: TextStyles
                                                                          .titleLargeDark(
                                                                              context)
                                                                      .copyWith(
                                                                    color: ColorManager
                                                                        .mainBlack,
                                                                  ),
                                                                  suffixIcon:
                                                                      Icon(
                                                                    Icons
                                                                        .keyboard_arrow_down,
                                                                    color: ColorManager
                                                                        .subTitleColor,
                                                                    size: 12.sp,
                                                                  ))))
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0,
                                                      vertical: 2),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'التاريخ',
                                                    style: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                            color: ColorManager
                                                                .subTitleColor,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  ),
                                                  Expanded(
                                                      child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 8.0),
                                                    child: InkWell(
                                                        onTap: () {
                                                          showDatePicker(
                                                                  builder:
                                                                      (context,
                                                                              child) =>
                                                                          Theme(
                                                                            data:
                                                                                ThemeData.dark(),
                                                                            child:
                                                                                child!,
                                                                          ),
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                  context:
                                                                      context,
                                                                  firstDate:
                                                                      DateTime(
                                                                          2000),
                                                                  lastDate:
                                                                      DateTime(
                                                                          2300),
                                                                  initialDate:
                                                                      DateTime
                                                                          .now())
                                                              .then(
                                                            (value) => context
                                                                    .read<
                                                                        BillAddCubit>()
                                                                    .billDateTextController
                                                                    .text =
                                                                value
                                                                    .toString()
                                                                    .substring(
                                                                        0, 10),
                                                          );
                                                          _10_notesFocus
                                                              .requestFocus();
                                                        },
                                                        child: AppFormTextField(
                                                            focus:
                                                                _09_dateFocus,
                                                            onSubmit:
                                                                (value) {},
                                                            onChanged:
                                                                (value) {},
                                                            controller: context
                                                                .read<
                                                                    BillAddCubit>()
                                                                .billDateTextController,
                                                            enabled: false,
                                                            validator: (value) =>
                                                                value!.isEmpty
                                                                    ? 'ادخل التاريخ'
                                                                    : null,
                                                            contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        4.w,
                                                                    vertical:
                                                                        16.h),
                                                            hintStyle: TextStyles
                                                                    .titleLargeDark(
                                                                        context)
                                                                .copyWith(
                                                              color: ColorManager
                                                                  .subTitleColor,
                                                            ),
                                                            hintText:
                                                                'YYYY/MM/DD',
                                                            inputStyle: TextStyles
                                                                    .titleLargeDark(
                                                                        context)
                                                                .copyWith(
                                                              color: ColorManager
                                                                  .mainBlack,
                                                            ))),
                                                  ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                case 5:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    bottom: 8.0),
                                                child: Text(
                                                  'ملاحظات',
                                                  style: TextStyles
                                                          .titleLargeDark(
                                                              context)
                                                      .copyWith(
                                                          color: ColorManager
                                                              .mainBlack,
                                                          fontWeight:
                                                              FontWeight.w500),
                                                ),
                                              ),
                                              AppFormTextField(
                                                  focus: _10_notesFocus,
                                                  onSubmit: (p0) => null,
                                                  controller: context
                                                      .read<BillAddCubit>()
                                                      .notesTextController,
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.r),
                                                    borderSide: BorderSide(
                                                        color: ColorManager
                                                            .lightGrey,
                                                        width: 2.0),
                                                  ),
                                                  hintStyle:
                                                      TextStyles.titleLargeDark(
                                                              context)
                                                          .copyWith(
                                                    color:
                                                        ColorManager.mediumGrey,
                                                  ),
                                                  inputStyle:
                                                      TextStyles.titleLargeDark(
                                                              context)
                                                          .copyWith(
                                                    color:
                                                        ColorManager.mainBlack,
                                                  ),
                                                  maxLines: 5,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                    horizontal: 2.w,
                                                    vertical: 8.h,
                                                  ),
                                                  hintText: 'أضف ملاحظاتك',
                                                  validator: (value) {},
                                                  onChanged: (value) {})
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                case 6:
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        top: 16.0, bottom: 24),
                                    child: Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4.r),
                                            color: ColorManager.mainGreen
                                                .withOpacity(0.1),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0, vertical: 8.0),
                                          child: BlocBuilder<BillAddCubit,
                                              BillAddStates>(
                                            builder: (context, state) => state
                                                    is BillAddStatesSuccess
                                                ? RichText(
                                                    text: TextSpan(
                                                        children: <TextSpan>[
                                                        TextSpan(
                                                          text: 'الإجمالى: ',
                                                          style: TextStyles
                                                                  .titleLargeDark(
                                                                      context)
                                                              .copyWith(
                                                                  color: ColorManager
                                                                      .darkOrange,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                        TextSpan(
                                                          text: context
                                                              .read<
                                                                  BillAddCubit>()
                                                              .totalTextController
                                                              .text,
                                                          style: TextStyles
                                                                  .titleLargeDark(
                                                                      context)
                                                              .copyWith(
                                                                  color: ColorManager
                                                                      .darkOrange,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700),
                                                        ),
                                                      ]))
                                                : state is BillAddStatesLoading
                                                    ? const CircularProgressIndicator()
                                                    : state
                                                            is BillAddStatesError
                                                        ? const Text('')
                                                        : RichText(
                                                            text: TextSpan(
                                                                children: <TextSpan>[
                                                                TextSpan(
                                                                  text:
                                                                      'الإجمالى: ',
                                                                  style: TextStyles.titleLargeDark(context).copyWith(
                                                                      color: ColorManager
                                                                          .darkOrange,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400),
                                                                ),
                                                                TextSpan(
                                                                  text: '0.0',
                                                                  style: TextStyles.titleLargeDark(context).copyWith(
                                                                      color: ColorManager
                                                                          .darkOrange,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700),
                                                                ),
                                                              ])),
                                          ),
                                        ),
                                        Spacer()
                                      ],
                                    ),
                                  );

                                default:
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 16.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0),
                                              child: AppTextButton(
                                                  buttHeight: 60.h,
                                                  borderRadius: 8,
                                                  buttonText: BlocBuilder<
                                                      BillAddCubit,
                                                      BillAddStates>(
                                                    builder: (context, state) => state
                                                            is BillAddStatesLoading
                                                        ? const CircularProgressIndicator()
                                                        : Text(
                                                            (MainClass.xNewBill)
                                                                ? 'إرسال الطلبيه'
                                                                : 'تحديث الطلبية',
                                                            style: TextStyles
                                                                .titleLargeLight(
                                                                    context)),
                                                  ),
                                                  onPressed: () {
                                                    if ((cubit.vendorId ?? 0) <=
                                                        0) {
                                                      MainClass.showMessageSnack(
                                                          context,
                                                          'يرجى تحديد التاجر',
                                                          ColorManager
                                                              .statusRed,
                                                          ColorManager
                                                              .mainWhite);
                                                      return;
                                                    } else if ((cubit
                                                                .driverId ??
                                                            0) <=
                                                        0) {
                                                      MainClass.showMessageSnack(
                                                          context,
                                                          'يرجى تحديد المندوب',
                                                          ColorManager
                                                              .statusRed,
                                                          ColorManager
                                                              .mainWhite);
                                                      return;
                                                    }
                                                    if (context
                                                        .read<BillAddCubit>()
                                                        .billAddFormKey
                                                        .currentState!
                                                        .validate()) {
                                                      BillAddData billAddData =
                                                          BillAddData(
                                                              id: MainClass.xNewBill
                                                                  ? null
                                                                  : MainClass
                                                                      .currBillId,
                                                              status: 'pending',
                                                              vendor_name: cubit
                                                                  .vendorTextController
                                                                  .text,
                                                              driver_name: cubit
                                                                  .driverNameTextController
                                                                  .text,
                                                              vendor_id: cubit
                                                                  .vendorId,
                                                              driver_id: cubit.driverId
                                                                  .toString(),
                                                              area: cubit
                                                                  .areaTextController
                                                                  .text,
                                                              receiver: cubit
                                                                  .recieverTextController
                                                                  .text,
                                                              receiver_phone: cubit
                                                                  .recieverPhoneTextController
                                                                  .text,
                                                              emira: cubit
                                                                  .emaraTextController
                                                                  .text,
                                                              notes: cubit
                                                                  .notesTextController
                                                                  .text,
                                                              cobon_number: cubit
                                                                  .cobonNumberTextController
                                                                  .text,
                                                              order_fees: int.parse(cubit
                                                                  .orderFeeTextController
                                                                  .text),
                                                              delivery_fees:
                                                                  int.parse(cubit.deliveryTextController.text),
                                                              total: int.parse(cubit.totalTextController.text),
                                                              date: DateTime.parse(
                                                                cubit
                                                                    .billDateTextController
                                                                    .text,
                                                              ),
                                                              pay_type: cubit.currPayType);
                                                      switch (
                                                          MainClass.xNewBill) {
                                                        case true:
                                                          context
                                                              .read<
                                                                  BillAddCubit>()
                                                              .addBillPay(
                                                                  context,
                                                                  billAddData)
                                                              .then((value) {
                                                            if (value) {
                                                              cubit.clearForm(
                                                                  context);
                                                              MainClass
                                                                  .showSuccessMessageDialog(
                                                                      context);
                                                              MainClass
                                                                  .currPageIndex = 3;
                                                              MainClass
                                                                  .pageController
                                                                  .jumpToPage(
                                                                      MainClass
                                                                          .currPageIndex);
                                                            }
                                                          });
                                                          break;
                                                        case false:
                                                          context
                                                              .read<
                                                                  BillAddCubit>()
                                                              .updateBillPay(
                                                                  context)
                                                              .then((value) {
                                                            if (value) {
                                                              cubit.clearForm(
                                                                  context);
                                                              MainClass
                                                                  .showSuccessMessageDialog(
                                                                      context);
                                                              MainClass
                                                                  .currPageIndex = 3;
                                                              MainClass
                                                                  .pageController
                                                                  .jumpToPage(
                                                                      MainClass
                                                                          .currPageIndex);
                                                            }
                                                          });
                                                          break;
                                                      }
                                                    }
                                                  }),
                                            )),
                                        Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8.0),
                                              child: AppTextButton(
                                                  buttHeight: 60.h,
                                                  backgroundColor:
                                                      ColorManager.mainWhite,
                                                  borderColor:
                                                      ColorManager.mainGreen,
                                                  borderRadius: 8,
                                                  buttonText: Text('تراجع',
                                                      style: TextStyles
                                                          .titleLargeDark(
                                                              context)),
                                                  onPressed: () {
                                                    cubit.clearForm(context);
                                                    MainClass.currPageIndex = 3;
                                                    MainClass.pageController
                                                        .jumpToPage(MainClass
                                                            .currPageIndex);
                                                  }),
                                            )),
                                      ],
                                    ),
                                  );
                              }
                            }),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ]),
    );
  }
}
