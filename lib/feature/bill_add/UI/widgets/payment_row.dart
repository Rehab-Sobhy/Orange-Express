import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/bill_add_cubit.dart';
import '../../logic/state/bill_add_states.dart';

class PaymentRow extends StatelessWidget {
  PaymentRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: IntrinsicHeight(
        child: Row(
          children: [
            BlocBuilder<BillAddCubit, BillAddStates>(builder: (context, state) {
              return Expanded(
                flex: 2,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'رسوم الطلبية',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                      Expanded(
                          child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: AppFormTextField(
                            enabled:
                                context.read<BillAddCubit>().currPayType == 0,
                            controller: context
                                .read<BillAddCubit>()
                                .orderFeeTextController,
                            hintStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.mediumGrey,
                            ),
                            inputStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.mediumGrey,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 16.h),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: BorderSide(
                                  color: ColorManager.lightGrey, width: 2.0),
                            ),
                            hintText: 'أدخل رسوم الطلبية',
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'ادخل رسوم الطلبية';
                              }
                            },
                            onChanged: (value) {
                              context.read<BillAddCubit>().countCost();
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
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'رسوم التوصيل',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: AppFormTextField(
                          controller: context
                              .read<BillAddCubit>()
                              .deliveryTextController,
                          hintStyle:
                              TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.mediumGrey,
                          ),
                          inputStyle:
                              TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.mediumGrey,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 5.w, vertical: 16.h),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(
                                color: ColorManager.lightGrey, width: 2.0),
                          ),
                          hintText: 'أدخل رسوم التوصيل',
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'ادخل رسوم التوصيل';
                            }
                          },
                          keyboardType: TextInputType.number,
                          onChanged: (value) {
                            context.read<BillAddCubit>().countCost();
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
  }
}
