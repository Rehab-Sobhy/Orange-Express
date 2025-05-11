import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_line_widget.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/address_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/buttons_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/driver_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/notes_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/payment_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/sent_to_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/total_pay_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/trader_cobone_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../../bill_pays/logic/cubit/bill_pays_cubit.dart';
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

  @override
  void initState() {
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
                              buttHeight: 55.h,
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
                              switch (index) {
                                case 0:
                                  return TraderCoboneRow();
                                case 1:
                                  return SentToRow();
                                case 2:
                                  return AddressRow();
                                case 3:
                                  return PaymentRow();
                                case 4:
                                  return DriverRow();
                                case 5:
                                  return NotesRow();
                                case 6:
                                  return TotalPayRow();

                                default:
                                  return ButtonsRow();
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
