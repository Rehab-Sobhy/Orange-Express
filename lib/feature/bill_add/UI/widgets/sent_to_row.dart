import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/wedgits/app_form_text_field.dart';
import '../../logic/cubit/bill_add_cubit.dart';

class SentToRow extends StatelessWidget {
  const SentToRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: IntrinsicHeight(
        child: Row(
          children: [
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
                      'المرسل إليه',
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
                              .recieverTextController,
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
                          hintText: 'أدخل إسم المرسل إليه',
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
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'رقم الهاتف',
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
                              .recieverPhoneTextController,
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
                          hintText: 'أدخل رقم الهاتف',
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
  }
}
