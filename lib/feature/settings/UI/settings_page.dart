import 'dart:io';

import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/Theming/styles.dart';
import '../logic/cubit/settings_cubit.dart';
import '../logic/state/settings_states.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    super.initState();
    context.read<SettingsCubit>().getSettings(context);
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<SettingsCubit>();

    return BlocBuilder<SettingsCubit, SettingsStates>(
      builder: (context, state) => SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
                child: Text(
              'إعدادات الشركة',
              style: TextStyles.headlineLargeDark(context)
                  .copyWith(color: Colors.grey, fontSize: 10.sp),
            )),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Divider(
                color: Colors.grey,
                thickness: 1,
              ),
            ),
            Form(
              key: context.read<SettingsCubit>().formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IntrinsicHeight(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16),
                                  child: Text(
                                    'إسم الشركة',
                                    style: TextStyles.titleLargeDark(context)
                                        .copyWith(
                                            color: Colors.grey, fontSize: 8.sp),
                                  ),
                                ),
                                Expanded(
                                    child: AppFormTextField(
                                        onSubmit: (value) {},
                                        controller: cubit.nameController,
                                        hintText: 'اسم الشركة',
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'ادخل اسم الشركة';
                                          }
                                        },
                                        inputStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: ColorManager.subTitleColor,
                                        ),
                                        onChanged: (value) {},
                                        hintStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: ColorManager.subTitleColor,
                                        ))),
                              ],
                            ),
                          ),
                          IntrinsicHeight(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16),
                                  child: SizedBox(
                                    width: 55.w,
                                    child: Text(
                                      'رقم الدخـول',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: Colors.grey,
                                              fontSize: 8.sp),
                                    ),
                                  ),
                                ),
                                Expanded(
                                    child: AppFormTextField(
                                        onSubmit: (value) {},
                                        controller: cubit.phoneController,
                                        hintText: 'رقم الدخـول',
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'ادخل رقم الدخول';
                                          }
                                        },
                                        onChanged: (value) {},
                                        inputStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: ColorManager.subTitleColor,
                                        ),
                                        hintStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: Colors.grey,
                                        ))),
                              ],
                            ),
                          ),
                          IntrinsicHeight(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16),
                                  child: SizedBox(
                                    width: 55.w,
                                    child: Text(
                                      'كلمة السر',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: Colors.grey,
                                              fontSize: 8.sp),
                                    ),
                                  ),
                                ),
                                Expanded(
                                    child: AppFormTextField(
                                        onSubmit: (value) {},
                                        controller: cubit.passController,
                                        isObscureText: true,
                                        hintText: 'كلمة السر',
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'ادخل كلمة السر';
                                          }
                                        },
                                        onChanged: (value) {},
                                        inputStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: ColorManager.subTitleColor,
                                        ),
                                        hintStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: Colors.grey,
                                        ))),
                              ],
                            ),
                          ),
                          IntrinsicHeight(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16),
                                  child: SizedBox(
                                    width: 55.w,
                                    child: Text(
                                      'أرقام الموبايل',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: Colors.grey,
                                              fontSize: 8.sp),
                                    ),
                                  ),
                                ),
                                Expanded(
                                    child: AppFormTextField(
                                        onSubmit: (value) {},
                                        controller:
                                            cubit.phoneNumbersController,
                                        hintText: 'أرقام الموبايل',
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return 'ادخل ارقام الموبايل';
                                          }
                                        },
                                        onChanged: (value) {},
                                        inputStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: ColorManager.subTitleColor,
                                        ),
                                        hintStyle:
                                            TextStyles.titleLargeDark(context)
                                                .copyWith(
                                          color: Colors.grey,
                                        ))),
                              ],
                            ),
                          ),
                          IntrinsicHeight(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8.0, horizontal: 16),
                                  child: SizedBox(
                                    width: 55.w,
                                    child: Text(
                                      'عنوان الشركة',
                                      style: TextStyles.titleLargeDark(context)
                                          .copyWith(
                                              color: Colors.grey,
                                              fontSize: 8.sp),
                                    ),
                                  ),
                                ),
                                AppFormTextField(
                                    onSubmit: (value) {},
                                    controller: cubit.addressController,
                                    hintText: 'العنـــوان',
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'ادخل العنـــوان';
                                      }
                                    },
                                    onChanged: (value) {},
                                    inputStyle:
                                        TextStyles.titleLargeDark(context)
                                            .copyWith(
                                      color: ColorManager.subTitleColor,
                                    ),
                                    hintStyle:
                                        TextStyles.titleLargeDark(context)
                                            .copyWith(
                                      color: Colors.grey,
                                    )),
                              ],
                            ),
                          ),
                          IntrinsicHeight(
                            child: Center(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16.0),
                                child: AppTextButton(
                                  buttHeight: 60.h,
                                  buttonText: (state is SettingsStatesLoading)
                                      ? CircularProgressIndicator()
                                      : Text('حفظ البيانات',
                                          style: TextStyles.headlineMediumLight(
                                              context)),
                                  onPressed: () async {
                                    if (cubit.formKey.currentState!
                                        .validate()) {
                                      await cubit
                                          .updateSetting(
                                        context,
                                        name: cubit.nameController.text,
                                        icon: cubit.image,
                                        phone: cubit.phoneController.text,
                                        pass: cubit.passController.text,
                                        phone_numbers:
                                            cubit.phoneNumbersController.text,
                                        address: cubit.addressController.text,
                                      )
                                          .then((value) async {
                                        if (value) {
                                          MainClass.showMessageSnack(
                                            context,
                                            'تم التعديل بنجاح',
                                            ColorManager.statusGreen,
                                            Colors.white,
                                          );
                                          MainClass.currPageIndex = 0;
                                          MainClass.pageController
                                              .jumpToPage(0);
                                        }
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 50.h)
                        ],
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('اللوجو',
                            style:
                                TextStyles.headlineLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            )),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                            onTap: () => cubit.pickLogoImage(),
                            child: Container(
                                width: 80.w,
                                height: 150.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: (cubit.image != null)
                                    ? Image.file(
                                        cubit.image ?? File(''),
                                        fit: BoxFit.fill,
                                      )
                                    : Image.network(
                                        cubit.logoLink!,
                                        fit: BoxFit.fill,
                                      )),
                          ),
                        ),
                      ],
                    )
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
