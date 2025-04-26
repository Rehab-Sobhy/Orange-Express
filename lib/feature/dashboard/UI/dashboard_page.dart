import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/dashboard/UI/widgets/chart_section_widget.dart';
import 'package:Orange_Express/feature/dashboard/data/models/dashboard_response.dart';
import 'package:Orange_Express/feature/home/UI/widgets/date_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/helpers/main_class.dart';
import '../logic/dashboard_cubit.dart';
import '../logic/dashboard_states.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  var cubit;
  @override
  void initState() {
    cubit = context.read<DashboardCubit>();
    super.initState();
    setState(() {
      cubit.getAlldashboard(context, DateTime.now());
    });
  }

  @override
  Widget build(BuildContext context) {
    cubit = context.read<DashboardCubit>();
    if (cubit.dashboardResponse == null) {
      cubit.getAlldashboard(context, DateTime.now());
    }
    var minYear = DateTime.now().year - 5;

    return BlocBuilder<DashboardCubit, DashboardStates>(
      builder: (context, state) => (state is DashboardStatesLoading)
          ? Center(
              child: CircularProgressIndicator(
                color: ColorManager.mainGreen,
              ),
            )
          : Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 20.0, horizontal: 10.0),
              child: Column(
                children: [
                  SizedBox(
                      height: 176.h,
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                                3,
                                (index) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8.0,
                                      ),
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          side: const BorderSide(
                                            color: ColorManager.lightGrey,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                        ),
                                        elevation: 4.5,
                                        child: Container(
                                          width: 310,
                                          height: 167.h,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                            color: ColorManager.mainWhite,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    width: 64,
                                                    height: 64,
                                                    decoration: BoxDecoration(
                                                      color: ColorManager
                                                          .lightOrange,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              6.0),
                                                      child: SvgPicture.asset(
                                                        _getCardImage(index),
                                                        width: 25.w,
                                                        height: 25.h,
                                                        colorFilter:
                                                            ColorFilter.mode(
                                                                ColorManager
                                                                    .darkGrey,
                                                                BlendMode
                                                                    .srcIn),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                    child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                      Text(
                                                        _getCardTitle(index),
                                                        style: TextStyles
                                                                .headlineSmallDark(
                                                                    context)
                                                            .copyWith(
                                                          color: ColorManager
                                                              .mainBlack,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                      _getCardSubTitle(
                                                          index,
                                                          context,
                                                          index > 1
                                                              ? true
                                                              : false,
                                                          cubit
                                                              .dashboardResponse!),
                                                    ]))
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ))),
                      )),
                  DateRowWidget(minYear: minYear),
                  Expanded(
                    child: SizedBox(
                      height: double.infinity.h,
                      width: double.infinity.w,
                      child: Card(
                        color: ColorManager.mainWhite,
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                            color: ColorManager.lightGrey,
                          ),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        elevation: 0,
                        child: ChartSectionWidget(
                            year: MainClass.currYear,
                            momth: MainClass.currMonth,
                            week: MainClass.currWeek),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _getCardSubTitle(int index, BuildContext context, bool isDown,
      DashboardResponse dashboardResponse) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: FittedBox(
              child: Text(
                  (index == 0)
                      ? dashboardResponse.data!.vendors.toString()
                      : (index == 1)
                          ? dashboardResponse.data!.drivers.toString()
                          : dashboardResponse.data!.revenue.toString(),
                  style: TextStyles.headlineLargeDark(context).copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 7.sp,
                  )),
            ),
          ),
          // FittedBox(
          //   child: Text('11.70',
          //       style: TextStyles.headlineLargeDark(context).copyWith(
          //           fontWeight: FontWeight.normal,
          //           fontSize: 6.sp,
          //           color: ColorManager.darkGrey)),
          // ),
          // (isDown)
          //     ? SvgPicture.asset(
          //         'assets/svgs/arrow_down.svg',
          //         height: 40.h,
          //       )
          //     : SvgPicture.asset(
          //         'assets/svgs/arrow_up.svg',
          //         height: 40.h,
          //       ),
          Spacer()
        ]);
  }

  String _getCardTitle(int index) {
    switch (index) {
      case 0:
        return 'التجار';
      case 1:
        return 'المندوبين';
      default:
        return 'إجمالي الإيردات';
    }
  }

  String _getCardImage(int index) {
    switch (index) {
      case 0:
        return 'assets/svgs/trader_icon.svg';
      case 1:
        return 'assets/svgs/driver_icon.svg';
      default:
        return 'assets/svgs/chart_icon.svg';
    }
  }
}
