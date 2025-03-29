import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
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
                    buttonText: 'إرسال الطلبيه',
                    textStyle: TextStyles.titleLargeLight(context),
                    onPressed: () {
                      MainClass.showSuccessMessageDialog(context);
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
                    buttonText: 'رجـــوع',
                    textStyle: TextStyles.titleLargeDark(context),
                    onPressed: () {}),
              )),
        ],
      ),
    );
  }
}
