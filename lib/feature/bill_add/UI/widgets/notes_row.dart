import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/wedgits/app_form_text_field.dart';

class NotesRow extends StatelessWidget {
  const NotesRow({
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'ملاحظات',
                    style: TextStyles.titleLargeDark(context).copyWith(
                        color: ColorManager.mainBlack,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                AppFormTextField(
                    controller:
                        context.read<BillAddCubit>().notesTextController,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide:
                          BorderSide(color: ColorManager.lightGrey, width: 2.0),
                    ),
                    hintStyle: TextStyles.titleLargeDark(context).copyWith(
                      color: ColorManager.mediumGrey,
                    ),
                    inputStyle: TextStyles.titleLargeDark(context).copyWith(
                      color: ColorManager.mainBlack,
                    ),
                    maxLines: 5,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 2.w,
                      vertical: 8.h,
                    ),
                    hintText: 'أضف ملاحظاتك',
                    validator: (value) {},
                    onChanged: (value) {})
              ],
            ),
          ),
        ],
      ),
    );
  }
}
