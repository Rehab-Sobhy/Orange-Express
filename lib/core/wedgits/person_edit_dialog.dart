import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:Orange_Express/feature/traders/logic/states/traders_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../feature/drivers/logic/cubit/drivers_cubit.dart';
import '../../feature/drivers/logic/states/drivers_states.dart';
import '../../feature/traders/logic/cubit/traders_cubit.dart';
import '../Theming/colors.dart';
import '../Theming/styles.dart';

class PersonEditDialog extends StatefulWidget {
  final bool isTrader;
  final bool isEditing;
  final int id;
  final String name;
  final String phone;
  final String pass;
  const PersonEditDialog(
      {super.key,
      required this.isTrader,
      required this.isEditing,
      required this.id,
      required this.name,
      required this.phone,
      required this.pass});

  @override
  State<PersonEditDialog> createState() => _PersonEditDialogState();
}

class _PersonEditDialogState extends State<PersonEditDialog> {
  @override
  Widget build(BuildContext context) {
    var cubitDriver = context.read<DriversCubit>();
    var cubitTrader = context.read<TradersCubit>();
    cubitTrader.nameController.text =
        (widget.isEditing && widget.isTrader) ? widget.name : '';
    cubitTrader.phoneController.text =
        (widget.isEditing && widget.isTrader) ? widget.phone : '';
    cubitTrader.passController.text =
        (widget.isEditing && widget.isTrader) ? widget.pass : '';
    cubitDriver.nameController.text =
        (widget.isEditing && !widget.isTrader) ? widget.name : '';
    cubitDriver.phoneController.text =
        (widget.isEditing && !widget.isTrader) ? widget.phone : '';
    cubitDriver.passController.text =
        (widget.isEditing && !widget.isTrader) ? widget.pass : '';
    return Directionality(
      textDirection: TextDirection.rtl,
      child: IntrinsicWidth(
        child: IntrinsicHeight(
          child: SizedBox(
            width: 150.w,
            child: Form(
                key:
                    widget.isTrader ? cubitTrader.formKey : cubitDriver.formKey,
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
                            style: TextStyles.headlineSmallDark(context)
                                .copyWith(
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
                            onSubmit: (value) {},
                            hintStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            inputStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            controller: (widget.isTrader)
                                ? cubitTrader.nameController
                                : cubitDriver.nameController,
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
                            onSubmit: (value) {},
                            hintStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            inputStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            controller: (widget.isTrader)
                                ? cubitTrader.phoneController
                                : cubitDriver.phoneController,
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
                        spacingVertical(8.0.w),
                        AppFormTextField(
                            onSubmit: (value) {},
                            controller: (widget.isTrader)
                                ? cubitTrader.passController
                                : cubitDriver.passController,
                            isObscureText: true,
                            hintText: 'كلمة المرور',
                            hintStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            inputStyle:
                                TextStyles.titleLargeDark(context).copyWith(
                              color: ColorManager.subTitleColor,
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'ادخل كلمة المرور';
                              } else if (value.length < 6) {
                                return 'كلمة المرور يجب ان تكون على الاقل 6 حروف';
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: AppTextButton(
                                  buttHeight: 60.h,
                                  borderRadius: 8,
                                  buttonText: (widget.isTrader)
                                      ? BlocBuilder<TradersCubit,
                                              TradersStates>(
                                          builder: (context, state) => state ==
                                                  TradersStatesLoading
                                              ? const CircularProgressIndicator()
                                              : Text(
                                                  'حفظ التاجر',
                                                  style: TextStyles
                                                      .titleLargeLight(context),
                                                ))
                                      : BlocBuilder<DriversCubit,
                                          DriversStates>(
                                          builder: (context, state) => state ==
                                                  DriversStatesLoading
                                              ? const CircularProgressIndicator()
                                              : Text(
                                                  'حفظ المندوب',
                                                  style: TextStyles
                                                      .titleLargeLight(context),
                                                ),
                                        ),
                                  onPressed: () async {
                                    switch (widget.isEditing) {
                                      case true:
                                        switch (widget.isTrader) {
                                          case true:
                                            if (cubitTrader
                                                .formKey.currentState!
                                                .validate()) {
                                              if (await cubitTrader
                                                  .updateTrader(context,
                                                      id: widget.id,
                                                      name: cubitTrader
                                                          .nameController.text,
                                                      phone: cubitTrader
                                                          .phoneController.text,
                                                      pass: cubitTrader
                                                          .passController.text)
                                                  .then((value) => value)) {
                                                cubitTrader.resetForm();
                                                cubitTrader.getTraders(
                                                    context, 0, '');
                                                Navigator.pop(context);
                                                MainClass.showMessageSnack(
                                                    context,
                                                    'تم التحديث بنجاح',
                                                    Colors.greenAccent,
                                                    ColorManager.mainWhite);
                                              }
                                            }
                                            break;
                                          default:
                                            if (cubitDriver
                                                .formKey.currentState!
                                                .validate()) {
                                              await cubitDriver
                                                  .updateDriver(context,
                                                      id: widget.id,
                                                      name: cubitDriver
                                                          .nameController.text,
                                                      phone: cubitDriver
                                                          .phoneController.text,
                                                      pass: cubitDriver
                                                          .passController.text)
                                                  .then((value) {
                                                cubitDriver.resetForm();
                                                cubitDriver.getDrivers(
                                                    context, 0, '');
                                                Navigator.pop(context);
                                                MainClass.showMessageSnack(
                                                    context,
                                                    'تم التحديث بنجاح',
                                                    Colors.greenAccent,
                                                    ColorManager.mainWhite);
                                              });
                                            }
                                            break;
                                        }
                                        break;
                                      default:
                                        switch (widget.isTrader) {
                                          case true:
                                            if (cubitTrader
                                                .formKey.currentState!
                                                .validate()) {
                                              await cubitTrader
                                                  .addTrader(context,
                                                      name: cubitTrader
                                                          .nameController.text,
                                                      phone: cubitTrader
                                                          .phoneController.text,
                                                      pass: cubitTrader
                                                          .passController.text)
                                                  .then((value) {
                                                if (value) {
                                                  cubitTrader.resetForm();
                                                  cubitTrader.getTraders(
                                                      context, 1, '');
                                                  Navigator.pop(context);
                                                  MainClass.showMessageSnack(
                                                      context,
                                                      'تم الحفظ بنجاح',
                                                      Colors.greenAccent,
                                                      ColorManager.mainWhite);
                                                }
                                              });
                                            }
                                            break;
                                          default:
                                            if (cubitDriver
                                                .formKey.currentState!
                                                .validate()) {
                                              await cubitDriver
                                                  .addDriver(context,
                                                      name: cubitDriver
                                                          .nameController.text,
                                                      phone: cubitDriver
                                                          .phoneController.text,
                                                      pass: cubitDriver
                                                          .passController.text)
                                                  .then((value) {
                                                if (value) {
                                                  cubitDriver.resetForm();
                                                  cubitDriver.getDrivers(
                                                      context, 1, '');
                                                  Navigator.pop(context);
                                                  MainClass.showMessageSnack(
                                                      context,
                                                      'تم الحفظ بنجاح',
                                                      Colors.greenAccent,
                                                      ColorManager.mainWhite);
                                                }
                                              });
                                            }
                                            break;
                                        }
                                    }
                                  }),
                            )),
                        Expanded(
                            flex: 2,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: AppTextButton(
                                  backgroundColor: ColorManager.mainWhite,
                                  buttHeight: 60.h,
                                  borderRadius: 8,
                                  buttonText: Text(
                                    'إلغاء',
                                    style: TextStyles.titleLargeDark(context),
                                  ),
                                  onPressed: () {
                                    cubitDriver.resetForm();
                                    cubitTrader.resetForm();
                                    Navigator.pop(context);
                                  }),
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
