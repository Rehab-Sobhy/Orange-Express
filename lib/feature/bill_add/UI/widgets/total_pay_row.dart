import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/bill_add/logic/state/bill_add_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../logic/cubit/bill_add_cubit.dart';

class TotalPayRow extends StatelessWidget {
  const TotalPayRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 24),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: ColorManager.mainGreen.withOpacity(0.1),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: BlocBuilder<BillAddCubit, BillAddStates>(
              builder: (context, state) => state is BillAddStatesSuccess
                  ? RichText(
                      text: TextSpan(children: <TextSpan>[
                      TextSpan(
                        text: 'الإجمالى: ',
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.darkOrange,
                            fontWeight: FontWeight.w400),
                      ),
                      TextSpan(
                        text: context
                            .read<BillAddCubit>()
                            .totalTextController
                            .text,
                        style: TextStyles.titleLargeDark(context).copyWith(
                            color: ColorManager.darkOrange,
                            fontWeight: FontWeight.w700),
                      ),
                    ]))
                  : state is BillAddStatesLoading
                      ? const CircularProgressIndicator()
                      : state is BillAddStatesError
                          ? const Text('')
                          : RichText(
                              text: TextSpan(children: <TextSpan>[
                              TextSpan(
                                text: 'الإجمالى: ',
                                style: TextStyles.titleLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.darkOrange,
                                        fontWeight: FontWeight.w400),
                              ),
                              TextSpan(
                                text: '0.0',
                                style: TextStyles.titleLargeDark(context)
                                    .copyWith(
                                        color: ColorManager.darkOrange,
                                        fontWeight: FontWeight.w700),
                              ),
                            ])),
            ),
          ),
          Spacer()
        ],
      ),
    );
  }
}
