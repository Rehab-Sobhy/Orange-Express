import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:Orange_Express/feature/bill_add/logic/state/bill_add_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/bill_add_cubit.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BillAddCubit>();
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Row(
        children: [
          Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: AppTextButton(
                    buttHeight: 52.h,
                    borderRadius: 8,
                    buttonText: BlocBuilder<BillAddCubit, BillAddStates>(
                      builder: (context, state) => state is BillAddStatesLoading
                          ? const CircularProgressIndicator()
                          : Text(
                              (MainClass.xNewBill)
                                  ? 'إرسال الطلبيه'
                                  : 'تحديث الطلبية',
                              style: TextStyles.headlineLargeLight(context)),
                    ),
                    onPressed: () {
                      if ((cubit.vendorId ?? 0) <= 0) {
                        MainClass.showMessageSnack(context, 'يرجى تحديد التاجر',
                            ColorManager.statusRed, ColorManager.mainWhite);
                        return;
                      } else if ((cubit.driverId ?? 0) <= 0) {
                        MainClass.showMessageSnack(
                            context,
                            'يرجى تحديد المندوب',
                            ColorManager.statusRed,
                            ColorManager.mainWhite);
                        return;
                      }
                      if (context
                          .read<BillAddCubit>()
                          .billAddFormKey
                          .currentState!
                          .validate()) {
                        BillAddData billAddData = BillAddData(
                            id: MainClass.xNewBill
                                ? null
                                : MainClass.currBillId,
                            status: 'pending',
                            vendor_name: cubit.vendorTextController.text,
                            driver_name: cubit.driverNameTextController.text,
                            vendor_id: cubit.vendorId,
                            driver_id: cubit.driverId.toString(),
                            area: cubit.areaTextController.text,
                            receiver: cubit.recieverTextController.text,
                            receiver_phone:
                                cubit.recieverPhoneTextController.text,
                            emira: cubit.emaraTextController.text,
                            notes: cubit.notesTextController.text,
                            cobon_number: cubit.cobonNumberTextController.text,
                            order_fees:
                                int.parse(cubit.orderFeeTextController.text),
                            delivery_fees:
                                int.parse(cubit.deliveryTextController.text),
                            total: int.parse(cubit.totalTextController.text),
                            date: DateTime.parse(
                              cubit.billDateTextController.text,
                            ),
                            pay_type: cubit.currPayType);
                        switch (MainClass.xNewBill) {
                          case true:
                            context
                                .read<BillAddCubit>()
                                .addBillPay(context, billAddData)
                                .then((value) {
                              if (value) {
                                cubit.clearForm(context);
                                MainClass.showSuccessMessageDialog(context);
                                MainClass.currPageIndex = 3;
                                MainClass.pageController
                                    .jumpToPage(MainClass.currPageIndex);
                              }
                            });
                            break;
                          case false:
                            context
                                .read<BillAddCubit>()
                                .updateBillPay(context)
                                .then((value) {
                              if (value) {
                                cubit.clearForm(context);
                                MainClass.showSuccessMessageDialog(context);
                                MainClass.currPageIndex = 3;
                                MainClass.pageController
                                    .jumpToPage(MainClass.currPageIndex);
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
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: AppTextButton(
                    buttHeight: 52.h,
                    backgroundColor: ColorManager.mainWhite,
                    borderColor: ColorManager.mainGreen,
                    borderRadius: 8,
                    buttonText: Text('تراجع',
                        style: TextStyles.headlineLargeDark(context)),
                    onPressed: () {
                      cubit.clearForm(context);
                      MainClass.currPageIndex = 3;
                      MainClass.pageController
                          .jumpToPage(MainClass.currPageIndex);
                    }),
              )),
        ],
      ),
    );
  }
}
