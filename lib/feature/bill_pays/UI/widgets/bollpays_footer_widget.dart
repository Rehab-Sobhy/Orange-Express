import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/bill_pays/data/models/bill_pays_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/helpers/main_class.dart';
import '../../logic/cubit/bill_pays_cubit.dart';
import '../../logic/states/bill_pays_states.dart';

class BillPaysFooterWidget extends StatelessWidget {
  final BillPaysResponse? billpaysResponse;
  const BillPaysFooterWidget({
    super.key,
    required this.billpaysResponse,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BillPaysCubit, BillPaysStates>(
      builder: (context, state) => SizedBox(
        height: 60.h,
        child: Row(children: [
          Expanded(
            child: Text(
                'عرض ${((billpaysResponse!.pagination == null) ? 0 : billpaysResponse!.pagination!.current_page)} إلى ${((billpaysResponse!.pagination == null) ? 0 : billpaysResponse!.pagination!.total)} من ${((billpaysResponse!.pagination == null) ? 0 : billpaysResponse!.pagination!.total)} مدخلاً',
                style: TextStyles.titleLargeDark(context)
                    .copyWith(color: ColorManager.subTitleColor)),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: InkWell(
                  onTap: () {
                    if (MainClass.currGettingpage > 1) {
                      MainClass.currGettingpage -= 1;
                      context.read<BillPaysCubit>().getBillPays(
                            context,
                          );
                    } else {
                      MainClass.showMessageSnack(
                          context,
                          'تم الوصول لبداية السجلات',
                          Colors.red,
                          ColorManager.mainWhite);
                    }
                  },
                  child: CircleAvatar(
                      backgroundColor: ColorManager.lightGrey,
                      radius: 22.r,
                      child: Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: ColorManager.subTitleColor,
                            size: 18,
                          ))),
                )),
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: (billpaysResponse!.pagination == null)
                    ? []
                    : List.generate(
                        (billpaysResponse!.pagination!.total! /
                                MainClass.perPage)
                            .ceil(),
                        (index) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: InkWell(
                                onTap: () {
                                  MainClass.currGettingpage = index + 1;
                                  context.read<BillPaysCubit>().getBillPays(
                                        context,
                                      );
                                },
                                child: CircleAvatar(
                                  backgroundColor:
                                      (MainClass.currGettingpage == index + 1)
                                          ? ColorManager.mainGreen
                                          : ColorManager.mainWhite,
                                  radius: 22.r,
                                  child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text((index + 1).toString(),
                                          style: TextStyles.titleMediumDark(
                                                  context)
                                              .copyWith(
                                                  color: (MainClass
                                                              .currGettingpage ==
                                                          index + 1)
                                                      ? ColorManager.mainWhite
                                                      : ColorManager.mainBlack,
                                                  fontWeight:
                                                      FontWeight.w500))),
                                ),
                              ),
                            ))),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: InkWell(
                  onTap: () {
                    if (MainClass.currGettingpage <
                        billpaysResponse!.pagination!.last_page!) {
                      MainClass.currGettingpage += 1;
                      context.read<BillPaysCubit>().getBillPays(
                            context,
                          );
                    } else {
                      MainClass.showMessageSnack(
                          context,
                          'تم الوصول لنهاية السجلات',
                          Colors.red,
                          ColorManager.mainWhite);
                    }
                  },
                  child: CircleAvatar(
                      backgroundColor: ColorManager.lightGrey,
                      radius: 22.r,
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: ColorManager.subTitleColor,
                        size: 18,
                      )),
                )),
          ]),
        ]),
      ),
    );
  }
}
