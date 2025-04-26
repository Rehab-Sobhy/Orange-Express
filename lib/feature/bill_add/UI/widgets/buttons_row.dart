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
                          status: 'pending',
                          vendor_name: context
                              .read<BillAddCubit>()
                              .vendorController
                              .text,
                          driver_name: context
                              .read<BillAddCubit>()
                              .driverNameController
                              .text,
                          vendor_id: cubit.vendorId,
                          driver_id: cubit.driverId.toString(),
                          area: cubit.areaController.text,
                          receiver: context
                              .read<BillAddCubit>()
                              .recieverController
                              .text,
                          receiver_phone: context
                              .read<BillAddCubit>()
                              .recieverPhoneController
                              .text,
                          emira: cubit.emaraController.text,
                          notes: cubit.notesController.text,
                          cobon_number: context
                              .read<BillAddCubit>()
                              .cobonNumberController
                              .text,
                          order_fees: int.parse(context
                              .read<BillAddCubit>()
                              .orderFeeController
                              .text),
                          delivery_fees: int.parse(context
                              .read<BillAddCubit>()
                              .deliveryController
                              .text),
                          total: int.parse(cubit.totalController.text),
                          date: DateTime.parse(
                            context
                                .read<BillAddCubit>()
                                .billDateController
                                .text,
                          ),
                        );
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
                                .updateBillPay(context,
                                    id: MainClass.currBillId ?? -1,
                                    data: billAddData)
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
