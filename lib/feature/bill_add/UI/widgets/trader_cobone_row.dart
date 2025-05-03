import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/feature/traders/logic/cubit/traders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/bill_add_cubit.dart';

class TraderCoboneRow extends StatelessWidget {
  const TraderCoboneRow({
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
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        'اسم التاجر',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                        child: InkWell(
                            onTap: () {
                              context
                                  .read<TradersCubit>()
                                  .getTraders(context, 0, '')
                                  .then(
                                    (value) => context
                                        .read<BillAddCubit>()
                                        .showSearchDialog(
                                          context,
                                          'التجار',
                                          value.data!.data!,
                                        ),
                                  );
                            },
                            child: AppFormTextField(
                                controller: context
                                    .read<BillAddCubit>()
                                    .vendorTextController,
                                enabled: false,
                                onChanged: (value) {},
                                validator: (value) =>
                                    value!.isEmpty ? 'ادخل اسم التاجر' : null,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 16.h),
                                hintStyle:
                                    TextStyles.titleLargeDark(context).copyWith(
                                  color: ColorManager.subTitleColor,
                                ),
                                hintText: 'ادخل اسم التاجر',
                                inputStyle:
                                    TextStyles.titleLargeDark(context).copyWith(
                                  color: ColorManager.mainBlack,
                                ),
                                suffixIcon: Icon(
                                  Icons.keyboard_arrow_down,
                                  color: ColorManager.subTitleColor,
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
                    const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        'رقم الكوبون',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                        child: AppFormTextField(
                      controller: context
                          .read<BillAddCubit>()
                          .cobonNumberTextController,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: ColorManager.lightGrey, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: ColorManager.lightGrey, width: 2.0),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 16.h),
                      hintText: 'أدخل رقم الكوبون',
                      hintStyle: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.subTitleColor,
                      ),
                      inputStyle: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.mainBlack,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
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
          ],
        ),
      ),
    );
  }
}
