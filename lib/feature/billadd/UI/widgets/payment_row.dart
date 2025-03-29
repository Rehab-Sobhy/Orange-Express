import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentRow extends StatelessWidget {
  const PaymentRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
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
                      'رسوم الطلبية',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: AppFormTextField(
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
                          validator: (value) {},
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
                      'رسوم التوصيل',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: AppFormTextField(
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
                          validator: (value) {},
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
