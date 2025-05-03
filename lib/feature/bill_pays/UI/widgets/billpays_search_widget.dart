import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/main_class.dart';
import '../../logic/cubit/bill_pays_cubit.dart';
import '../../logic/states/bill_pays_states.dart';

class BillPayssearchWidget extends StatelessWidget {
  const BillPayssearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BillPaysCubit>();
    cubit.currentFromDateController.text =
        DateTime.now().toString().substring(0, 10);
    cubit.fromDate = DateTime.parse(cubit.currentFromDateController.text);
    cubit.currentToDateController.text =
        DateTime.now().toString().substring(0, 10);
    cubit.toDate = DateTime.parse(cubit.currentToDateController.text);
    cubit.getBillPays(context, 0);
    return BlocBuilder<BillPaysCubit, BillPaysStates>(
      builder: (context, state) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: SizedBox(
          width: double.infinity,
          height: 70.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                  flex: 1,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(children: [
                        InkWell(
                          onTap: () {
                            cubit.changeIsToday(!cubit.isNotToday);
                            if (!cubit.isNotToday) {
                              cubit.currentToDateController.text =
                                  DateTime.now().toString().substring(0, 10);
                              cubit.currentToDateController.text =
                                  DateTime.now().toString().substring(0, 10);
                              cubit.getBillPays(context, 0);
                              cubit.fromDate = DateTime.parse(
                                  cubit.currentFromDateController.text);
                              cubit.toDate = DateTime.parse(
                                  cubit.currentToDateController.text);
                              cubit.getBillPays(context, 0);
                            }
                          },
                          child: IntrinsicWidth(
                            child: Row(
                              children: [
                                Switch(
                                    value: cubit.isNotToday,
                                    onChanged: (value) =>
                                        cubit.changeIsToday(value)),
                                Text(cubit.isNotToday ? 'فترة' : 'اليوم',
                                    style: TextStyles.titleLargeDark(context)
                                        .copyWith(
                                            color: ColorManager.subTitleColor)),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Visibility(
                            visible: cubit.isNotToday,
                            child: Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: InkWell(
                                          onTap: () {
                                            showDatePicker(
                                                    builder: (context, child) =>
                                                        Theme(
                                                          data:
                                                              ThemeData.dark(),
                                                          child: child!,
                                                        ),
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    context: context,
                                                    firstDate: DateTime(1900),
                                                    lastDate: DateTime(3000),
                                                    initialDate: DateTime.now())
                                                .then((value) {
                                              cubit.currentFromDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              cubit.fromDate = DateTime.parse(
                                                  cubit
                                                      .currentFromDateController
                                                      .text);

                                              cubit.getBillPays(context, 0);
                                            });
                                          },
                                          child: AppFormTextField(
                                              onChanged: (value) {},
                                              controller: context
                                                  .read<BillPaysCubit>()
                                                  .currentFromDateController,
                                              enabled: false,
                                              validator: (value) =>
                                                  value!.isEmpty
                                                      ? 'ادخل التاريخ'
                                                      : null,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 4.w,
                                                      vertical: 16.h),
                                              hintStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color:
                                                    ColorManager.subTitleColor,
                                              ),
                                              hintText: 'YYYY/MM/DD',
                                              inputStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color: ColorManager.mainBlack,
                                              ))),
                                    )),
                                Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0),
                                      child: InkWell(
                                          onTap: () {
                                            showDatePicker(
                                                    builder: (context, child) =>
                                                        Theme(
                                                          data:
                                                              ThemeData.dark(),
                                                          child: child!,
                                                        ),
                                                    textDirection:
                                                        TextDirection.rtl,
                                                    context: context,
                                                    firstDate: DateTime(2000),
                                                    lastDate: DateTime(2300),
                                                    initialDate: DateTime.now())
                                                .then((value) {
                                              cubit.currentToDateController
                                                      .text =
                                                  value
                                                      .toString()
                                                      .substring(0, 10);
                                              cubit.toDate = DateTime.parse(
                                                  cubit.currentToDateController
                                                      .text);

                                              cubit.getBillPays(context, 0);
                                            });
                                          },
                                          child: AppFormTextField(
                                              onChanged: (value) {},
                                              controller: context
                                                  .read<BillPaysCubit>()
                                                  .currentToDateController,
                                              enabled: false,
                                              validator: (value) =>
                                                  value!.isEmpty
                                                      ? 'ادخل التاريخ'
                                                      : null,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 4.w,
                                                      vertical: 16.h),
                                              hintStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color:
                                                    ColorManager.subTitleColor,
                                              ),
                                              hintText: 'YYYY/MM/DD',
                                              inputStyle:
                                                  TextStyles.titleLargeDark(
                                                          context)
                                                      .copyWith(
                                                color: ColorManager.mainBlack,
                                              ))),
                                    )),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: AppFormTextField(
                              hintText: 'إبحث برقم الكوبون',
                              hintStyle:
                                  TextStyles.titleLargeDark(context).copyWith(
                                color: ColorManager.subTitleColor,
                              ),
                              inputStyle: TextStyles.titleLargeDark(context)
                                  .copyWith(color: ColorManager.mainBlack),
                              validator: (value) {},
                              onChanged: (value) {
                                cubit.searchController.text = value!;
                                cubit.getBillPays(context, 0);
                              }),
                        ),
                      ]))),
              SizedBox(
                width: 80.w,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppTextButton(
                      borderRadius: 8,
                      borderWidth: 2.0,
                      buttHeight: 55.h,
                      backgroundColor: ColorManager.mainWhite,
                      buttonText: Text('إضافة فاتورة',
                          style: TextStyles.titleLargeDark(context)),
                      icon: CircleAvatar(
                        radius: 18.r,
                        backgroundColor: ColorManager.mainGreen,
                        child: const Icon(
                          Icons.add,
                          size: 30,
                          color: ColorManager.mainWhite,
                        ),
                      ),
                      onPressed: () {
                        MainClass.xNewBill = true;
                        MainClass.currPageIndex = 6;
                        MainClass.pageController.jumpToPage(
                          MainClass.currPageIndex,
                        );
                      }),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
