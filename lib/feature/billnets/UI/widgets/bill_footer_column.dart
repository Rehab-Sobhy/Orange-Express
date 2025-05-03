import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/helpers/main_class.dart';
import '../../../bill_pays/data/models/bill_pays_page_data.dart';

class BillFooterColumn extends StatelessWidget {
  final int? index;
  final BillPaysPageData? item;
  const BillFooterColumn({super.key, required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: IntrinsicHeight(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الملاحظات',
                style: TextStyles.tableHeader(context),
              ),
              spacingVertical(8.0.h),
              Expanded(
                child: AppFormTextField(
                  enabled: false,
                  controller: context.read<BillAddCubit>().notesTextController,
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        color: ColorManager.lightGrey, width: 1.0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        color: ColorManager.lightGrey, width: 1.0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: EdgeInsets.all(3.w),
                  hintText: item!.notes ?? 'لا يوجد ملاحظات',
                  hintStyle: TextStyles.titleLargeDark(context).copyWith(
                    color: ColorManager.mainBlack,
                  ),
                  inputStyle: TextStyles.titleLargeDark(context).copyWith(
                    color: ColorManager.mainBlack,
                  ),
                  maxLines: 5,
                  validator: (value) {},
                  onChanged: (value) {},
                ),
              ),
              spacingVertical(8.0.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: SizedBox(
                      width: 40.w,
                      child: TextButton(
                          style: TextButton.styleFrom(
                            minimumSize: Size(40.w, 40.h),
                            elevation: 2,
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                            ),
                            shadowColor: ColorManager.lightGrey,
                            backgroundColor: ColorManager.lightGrey,
                          ),
                          onPressed: () {
                            if (item!.image != null) {
                              MainClass.showDialogMessage(
                                  context,
                                  'ملحقات الطلبية',
                                  Container(
                                    height: 500.h,
                                    width: 100.w,
                                    decoration: BoxDecoration(
                                        image: DecorationImage(
                                      image:
                                          NetworkImage(item!.image!.toString()),
                                      fit: BoxFit.fill,
                                    )),
                                  ),
                                  true);
                            } else {
                              MainClass.showDialogMessage(
                                  context,
                                  'ملحقات الطلبية',
                                  Text(
                                    'لا يوجد مرفقات لهذه الطلبية',
                                    style:
                                        TextStyles.headlineMediumDark(context)
                                            .copyWith(
                                      color: ColorManager.mainBlack,
                                    ),
                                  ),
                                  true);
                            }
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Row(
                                children: [
                                  Icon(Icons.attach_file,
                                      color: ColorManager.mainBlack),
                                  Text(
                                    'مرفقات',
                                    style: TextStyles.titleLargeDark(context)
                                        .copyWith(
                                      color: ColorManager.mainBlack,
                                    ),
                                  ),
                                ],
                              )),
                              SvgPicture.asset('assets/svgs/download.svg',
                                  width: 25.w, height: 25.h),
                            ],
                          )),
                    ),
                  ),
                  Text(
                    '${index! + 1}',
                    style: TextStyles.headlineLargeDark(context).copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 7.sp,
                    ),
                  ),
                ],
              ),
            ]),
      ),
    );
  }
}
