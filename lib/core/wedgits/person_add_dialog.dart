import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Theming/colors.dart';
import '../Theming/styles.dart';

class PersonAddDialog extends StatefulWidget {
  final bool isTrader;
  final bool isEditing;
  final int id;
  final String name;
  const PersonAddDialog(
      {super.key,
      required this.isTrader,
      required this.isEditing,
      required this.id,
      required this.name});

  @override
  State<PersonAddDialog> createState() => _TraderAddDialogState();
}

class _TraderAddDialogState extends State<PersonAddDialog> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: IntrinsicWidth(
        child: IntrinsicHeight(
          child: SizedBox(
            width: 150.w,
            child: Form(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Text(
                        widget.isEditing
                            ? 'تعديل "${widget.name}"'
                            : 'اضافة ${widget.isTrader ? 'تاجر' : 'مندوب'}',
                        style: TextStyles.headlineSmallDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    Spacer(),
                    CircleAvatar(
                      radius: 20.r,
                      backgroundColor: ColorManager.lightGrey,
                      child: InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Icon(
                            Icons.close,
                            size: 30,
                          )),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('الاسم كامل',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.w500)),
                    AppFormTextField(
                        hintText: 'الاسم كامل',
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'ادخل الاسم كامل';
                          }
                        },
                        onChanged: (value) {}),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('رقم الهاتف',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.w500)),
                    AppFormTextField(
                        hintText: 'رقم الهاتف',
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'ادخل رقم الهاتف';
                          }
                        },
                        onChanged: (value) {}),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text('كلمة المرور',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.w500)),
                    AppFormTextField(
                        isObscureText: true,
                        hintText: 'كلمة المرور',
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'ادخل كلمة المرور';
                          }
                        },
                        onChanged: (value) {}),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(children: [
                    Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: AppTextButton(
                              buttHeight: 52.h,
                              borderRadius: 8,
                              buttonText: Text(
                                'حفظ',
                                style: TextStyles.titleLargeLight(context),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                MainClass.showMessageSnack(
                                    context,
                                    'تم الحفظ بنجاح',
                                    Colors.greenAccent,
                                    ColorManager.mainWhite);
                              }),
                        )),
                    Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: AppTextButton(
                              buttHeight: 52.h,
                              borderRadius: 8,
                              buttonText: Text(
                                'إلغاء',
                                style: TextStyles.titleLargeLight(context),
                              ),
                              onPressed: () {}),
                        )),
                  ]),
                )
              ],
            )),
          ),
        ),
      ),
    );
  }
}
