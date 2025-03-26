import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BillFooterColumn extends StatelessWidget {
  const BillFooterColumn({Key? key}) : super(key: key);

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
              Expanded(
                child: AppFormTextField(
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
                  hintText: 'ملاحظات',
                  maxLines: 5,
                  validator: (value) {},
                  onChanged: (value) {},
                ),
              ),
              Row(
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
                          onPressed: () {},
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Row(
                                children: [
                                  Icon(Icons.attach_file,
                                      color: ColorManager.mainBlack),
                                  const Text('مرفقات'),
                                ],
                              )),
                              SvgPicture.asset('assets/svgs/download.svg',
                                  width: 25.w, height: 25.h),
                            ],
                          )),
                    ),
                  ),
                ],
              ),
            ]),
      ),
    );
  }
}
