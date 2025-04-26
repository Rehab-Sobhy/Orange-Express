import 'package:Orange_Express/core/helpers/main_class.dart';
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

class BillAddPage extends StatefulWidget {
  BillAddPage({
    super.key,
  });

  @override
  State<BillAddPage> createState() => _BillAddPageState();
}

class _BillAddPageState extends State<BillAddPage> {
  @override
  void initState() {
    super.initState();

    setState(() {
      if (MainClass.xNewBill) {
        context.read<BillAddCubit>().clearForm(context);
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
            SizedBox(
              height: 40.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 1,
                    child: Text(
                      'تسجيل فاتورة',
                      style: TextStyles.headlineSmallDark(context).copyWith(
                          color: ColorManager.mainBlack,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: AppTextButton(
                            borderColor: ColorManager.statusRed,
                            backgroundColor: ColorManager.mainWhite,
                            borderRadius: 8,
                            buttWidth: 60.w,
                            buttonText: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/svgs/delete.svg',
                                  width: 20.w,
                                  height: 20.h,
                                  colorFilter: ColorFilter.mode(
                                      ColorManager.statusRed, BlendMode.srcIn),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0),
                                    child: Text(
                                      'حذف الطلبية',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: ColorManager.statusRed),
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
                        textStyle: TextStyles.titleMediumDark(context).copyWith(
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
                              label: 'مرفوضة',
                              value: 'مرفوضة',
                              leadingIcon: Checkbox(
                                  activeColor: ColorManager.mainGreen,
                                  value: MainClass.currBillState
                                      .contains('مرفوضة'),
                                  onChanged: (value) {
                                    setState(() {
                                      MainClass.currBillState = 'مرفوضة';
                                    });
                                  })),
                          DropdownMenuEntry(
                              label: 'ملغاه',
                              value: 'ملغاه',
                              leadingIcon: Checkbox(
                                  activeColor: ColorManager.mainGreen,
                                  value:
                                      MainClass.currBillState.contains('ملغاه'),
                                  onChanged: (value) {
                                    setState(() {
                                      MainClass.currBillState = 'ملغاه';
                                    });
                                  })),
                        ],
                      ),
                    ],
                  )
                ],
              ),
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
