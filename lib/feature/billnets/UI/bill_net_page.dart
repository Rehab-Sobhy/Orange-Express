import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_net_table_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../../bill_pays/logic/states/bill_pays_states.dart';

class BillNetPage extends StatefulWidget {
  const BillNetPage({super.key});

  @override
  State<BillNetPage> createState() => _BillNetPageState();
}

class _BillNetPageState extends State<BillNetPage> {
  String? _status = 'الكل';

  @override
  void initState() {
    super.initState();
    setState(() {
      MainClass.perPage = 0;
      context.read<BillPaysCubit>().getBillPays(context, 0, '');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                          child: Text('مستخلص الفاتورة',
                              style: TextStyles.tableHeader(context))),
                      // TextButton.icon(
                      //   icon: SvgPicture.asset('assets/svgs/export.svg',
                      //       width: 25.w, height: 25.h),
                      //   label: const Text('إصدار'),
                      //   style: TextButton.styleFrom(
                      //     textStyle: TextStyles.titleLargeLight(context),
                      //     minimumSize: Size(40.w, 40.h),
                      //     elevation: 3,
                      //     shape: const RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.all(Radius.circular(8)),
                      //     ),
                      //     shadowColor: ColorManager.mainGreen,
                      //     foregroundColor: ColorManager.mainWhite,
                      //     backgroundColor: ColorManager.mainGreen,
                      //   ),
                      //   onPressed: () {},
                      // )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: AppFormTextField(
                                    backgroundColor: ColorManager.lightGrey,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 5.w,
                                      vertical: 5.h,
                                    ),
                                    suffixIcon: InkWell(
                                      onTap: () {},
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0),
                                        child: CircleAvatar(
                                          radius: 10.r,
                                          backgroundColor:
                                              ColorManager.subTitleColor,
                                          child: const Icon(
                                            Icons.close,
                                            color: ColorManager.mainWhite,
                                            size: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      MainClass.perPage = 0;
                                      context
                                          .read<BillPaysCubit>()
                                          .getBillPays(context, 0, value!);
                                    },
                                    validator: (p0) => null,
                                    hintText: 'إسم العميل',
                                    hintStyle:
                                        TextStyles.titleMediumDark(context)
                                            .copyWith(
                                                color: ColorManager.mainBlack)),
                              ),
                              // Expanded(
                              //   child: Padding(
                              //     padding: const EdgeInsets.symmetric(
                              //         horizontal: 12.0),
                              //     child: AppFormTextField(
                              //         contentPadding: EdgeInsets.symmetric(
                              //           horizontal: 5.w,
                              //           vertical: 5.h,
                              //         ),
                              //         suffixIcon: InkWell(
                              //           onTap: () {},
                              //           child: Padding(
                              //             padding: const EdgeInsets.symmetric(
                              //                 horizontal: 8.0),
                              //             child: CircleAvatar(
                              //               radius: 10.r,
                              //               backgroundColor:
                              //                   ColorManager.subTitleColor,
                              //               child: const Icon(
                              //                 Icons.close,
                              //                 color: ColorManager.mainWhite,
                              //                 size: 15,
                              //               ),
                              //             ),
                              //           ),
                              //         ),
                              //         onChanged: (value) {},
                              //         validator: (p0) => null,
                              //         hintText: '25/12/2025',
                              //         hintStyle:
                              //             TextStyles.titleMediumDark(context)
                              //                 .copyWith(
                              //                     color:
                              //                         ColorManager.mainBlack)),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        Spacer(),
                        // DropdownMenu(
                        //   menuStyle: MenuStyle(
                        //     backgroundColor: WidgetStatePropertyAll<Color>(
                        //       ColorManager.mainWhite,
                        //     ),
                        //   ),
                        //   initialSelection: 'الحالة : الكل',
                        //   onSelected: (value) =>
                        //       setState(() => _status = 'الحالة : $value'),
                        //   width: 40.w,
                        //   enableSearch: true,
                        //   hintText: 'الحالة :$_status',
                        //   textStyle:
                        //       TextStyles.titleMediumDark(context).copyWith(
                        //     color: ColorManager.mainBlack,
                        //   ),
                        //   trailingIcon: const Icon(
                        //     Icons.arrow_drop_down,
                        //     color: ColorManager.subTitleColor,
                        //     size: 25,
                        //   ),
                        //   inputDecorationTheme: InputDecorationTheme(
                        //     contentPadding: EdgeInsets.symmetric(
                        //       horizontal: 2.w,
                        //       vertical: 1.h,
                        //     ),
                        //     filled: true,
                        //     fillColor: ColorManager.mainWhite,
                        //     border: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(8.r),
                        //       borderSide:
                        //           BorderSide(color: ColorManager.subTitleColor),
                        //     ),
                        //   ),
                        //   dropdownMenuEntries: [
                        //     DropdownMenuEntry(
                        //         label: 'الكل', value: 'الحالة : الكل'),
                        //     DropdownMenuEntry(
                        //         label: 'sdfsdf', value: 'الحالة : sdfsd'),
                        //   ],
                        // )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<BillPaysCubit, BillPaysStates>(
                builder: (context, state) => state is BillPaysStatesLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: context
                            .read<BillPaysCubit>()
                            .billpaysResponse!
                            .data!
                            .length,
                        itemBuilder: ((context, index) => IntrinsicHeight(
                            child: BillNetTableWidget(index: index))),
                      ),
              ),
            )
          ]),
    );
  }
}
