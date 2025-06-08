import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:Orange_Express/core/wedgits/person_edit_dialog.dart';
import 'package:Orange_Express/feature/traders/logic/cubit/traders_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TraderSearchWidget extends StatelessWidget {
  const TraderSearchWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 70.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: AppFormTextField(
                  onSubmit: (value) {},
                  suffixIcon: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: const Icon(
                      Icons.search,
                      color: ColorManager.subTitleColor,
                      size: 35,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  backgroundColor: ColorManager.lightGrey,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 5.w, vertical: 15.h),
                  borderRadius: 8,
                  hintStyle: TextStyles.titleLargeDark(context)
                      .copyWith(color: ColorManager.subTitleColor),
                  hintText: 'ابحث بالاسم/رقم الهاتف',
                  validator: (value) => null,
                  onChanged: (value) {
                    MainClass.isDataLoaded = true;
                    context.read<TradersCubit>().getTraders(context, 0, value!);
                  }),
            ),
          ),
          Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: AppTextButton(
                    borderRadius: 8,
                    borderWidth: 2.0,
                    buttHeight: 60.h,
                    backgroundColor: ColorManager.mainWhite,
                    buttonText: Text('إضافة تاجر',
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
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                                backgroundColor: ColorManager.mainWhite,
                                content: IntrinsicHeight(
                                    child: IntrinsicWidth(
                                        child: PersonEditDialog(
                                  isTrader: true,
                                  isEditing: false,
                                  id: -1,
                                  name: '',
                                  phone: '',
                                  pass: '',
                                ))));
                          });
                    }),
              ))
        ],
      ),
    );
  }
}
