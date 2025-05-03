import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/wedgits/app_form_text_field.dart';
import '../../logic/cubit/bill_add_cubit.dart';

class AddressRow extends StatefulWidget {
  const AddressRow({
    super.key,
  });

  @override
  State<AddressRow> createState() => _AddressRowState();
}

class _AddressRowState extends State<AddressRow> {
  List emaratSearchList = [];
  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BillAddCubit>();
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Text(
                        'الإمارة',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                        child: InkWell(
                            onTap: () {
                              context.read<BillAddCubit>().showSearchDialog(
                                  context, 'الإمارات', emaratSearchList);
                            },
                            child: AppFormTextField(
                                controller: context
                                    .read<BillAddCubit>()
                                    .emaraTextController,
                                enabled: false,
                                onChanged: (value) {},
                                validator: (value) =>
                                    value!.isEmpty ? 'ادخل الإمارة' : null,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 4.w, vertical: 16.h),
                                hintStyle:
                                    TextStyles.titleLargeDark(context).copyWith(
                                  color: ColorManager.subTitleColor,
                                ),
                                hintText: 'ادخل الإمارة',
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
                        'المنطقة',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.subTitleColor,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Expanded(
                        child: AppFormTextField(
                      controller:
                          context.read<BillAddCubit>().areaTextController,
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
                      hintText: 'أدخل المنطقة',
                      hintStyle: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.subTitleColor,
                      ),
                      inputStyle: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.mainBlack,
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'ادخل المنطقة';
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
