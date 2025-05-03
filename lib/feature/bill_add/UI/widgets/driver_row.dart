import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/drivers/logic/cubit/drivers_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/wedgits/app_form_text_field.dart';
import '../../logic/cubit/bill_add_cubit.dart';

class DriverRow extends StatelessWidget {
  const DriverRow({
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
                        'اسم المندوب',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                        child: InkWell(
                            onTap: () {
                              context
                                  .read<DriversCubit>()
                                  .getDrivers(context, 0, '')
                                  .then(
                                    (value) => context
                                        .read<BillAddCubit>()
                                        .showSearchDialog(
                                          context,
                                          'المندوبين',
                                          value.data!.data!,
                                        ),
                                  );
                            },
                            child: AppFormTextField(
                                controller: context
                                    .read<BillAddCubit>()
                                    .driverNameTextController,
                                enabled: false,
                                onChanged: (value) {},
                                validator: (value) =>
                                    value!.isEmpty ? 'ادخل اسم المندوب' : null,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 16.h),
                                hintStyle:
                                    TextStyles.titleLargeDark(context).copyWith(
                                  color: ColorManager.subTitleColor,
                                ),
                                hintText: 'ادخل اسم المندوب',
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
                    Text(
                      'التاريخ',
                      style: TextStyles.titleLargeDark(context).copyWith(
                          color: ColorManager.subTitleColor,
                          fontWeight: FontWeight.w500),
                    ),
                    Expanded(
                        child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: InkWell(
                          onTap: () {
                            showDatePicker(
                                    builder: (context, child) => Theme(
                                          data: ThemeData.dark(),
                                          child: child!,
                                        ),
                                    textDirection: TextDirection.rtl,
                                    context: context,
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2300),
                                    initialDate: DateTime.now())
                                .then(
                              (value) => context
                                  .read<BillAddCubit>()
                                  .billDateTextController
                                  .text = value.toString().substring(0, 10),
                            );
                          },
                          child: AppFormTextField(
                              onChanged: (value) {},
                              controller: context
                                  .read<BillAddCubit>()
                                  .billDateTextController,
                              enabled: false,
                              validator: (value) =>
                                  value!.isEmpty ? 'ادخل التاريخ' : null,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 16.h),
                              hintStyle:
                                  TextStyles.titleLargeDark(context).copyWith(
                                color: ColorManager.subTitleColor,
                              ),
                              hintText: 'YYYY/MM/DD',
                              inputStyle:
                                  TextStyles.titleLargeDark(context).copyWith(
                                color: ColorManager.mainBlack,
                              ))),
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
