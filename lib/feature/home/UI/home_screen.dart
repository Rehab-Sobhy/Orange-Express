import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/core/helpers/sizes_and_spaces.dart';
import 'package:Orange_Express/core/networking/api_constants.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/home/UI/widgets/home_header_widget.dart';
import 'package:Orange_Express/feature/notifications/logic/notify_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../../../core/wedgits/app_line_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _getPageIndex();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
          body: Center(
        child: Row(
          children: [
            Container(
                width: 300,
                height: double.infinity.h,
                decoration: BoxDecoration(
                    // borderRadius: BorderRadius.only(
                    //     topLeft: Radius.circular(20.r),
                    //     bottomLeft: Radius.circular(20.r)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        spreadRadius: 8,
                        blurRadius: 8,
                        offset:
                            const Offset(0, 3), // changes position of shadow
                      ),
                    ],
                    shape: BoxShape.rectangle,
                    color: ColorManager.mainWhite),
                child: SizedBox(
                  width: 300,
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        imageLinks
                            .orangeexpress_App_LogoLink[MainClass.custIndex],
                        width: MediaQuery.of(context).size.width * 0.3.w,
                        height: MediaQuery.of(context).size.height * 0.12.h,
                        colorFilter: ColorFilter.mode(
                          ColorManager.mainGreen,
                          BlendMode.srcIn,
                        ),
                      ),
                      spacingVertical(
                          MediaQuery.of(context).size.height * 0.005.h),
                      Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(6, (index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 4.0),
                              child: InkWell(
                                onTap: () {
                                  if (MainClass.currPageIndex != index) {
                                    _getToPage(index);
                                  }
                                  print(index);
                                },
                                child: Row(
                                  children: [
                                    (MainClass.currPageIndex == index)
                                        ? Container(
                                            width: 2.w,
                                            height: 50.h,
                                            decoration: const BoxDecoration(
                                                borderRadius: BorderRadius.all(
                                                  Radius.circular(8),
                                                ),
                                                color: ColorManager.mainGreen),
                                          )
                                        : SizedBox(
                                            width: 4.w,
                                          ),
                                    Expanded(
                                        child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0),
                                      child: Container(
                                        height: 50.h,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(8.r),
                                            ),
                                            color: (MainClass.currPageIndex ==
                                                    index)
                                                ? ColorManager.mainGreen
                                                : ColorManager.mainWhite),
                                        child: Row(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: _getPageIcon(
                                                  index,
                                                  (MainClass.currPageIndex ==
                                                      index),
                                                  35),
                                            ),
                                            Text(
                                              _getPageName(index),
                                              style: (MainClass.currPageIndex ==
                                                      index)
                                                  ? TextStyles.titleLargeLight(
                                                      context)
                                                  : TextStyles.titleLargeLight(
                                                          context)
                                                      .copyWith(
                                                          color: ColorManager
                                                              .darkGrey),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )),
                                  ],
                                ),
                              ),
                            );
                          }))
                    ],
                  ),
                )),
            Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeHeaderWidget(),
                    AppLine(
                      width: double.infinity,
                      height: 1.h,
                    ),
                    Expanded(
                      child: PageView.builder(
                        itemCount: MainClass.pages.length,
                        itemBuilder: (context, index) =>
                            MainClass.pages[MainClass.currPageIndex],
                        physics: const NeverScrollableScrollPhysics(),
                        controller: MainClass.pageController,
                        scrollDirection: Axis.horizontal,
                      ),
                    )
                  ]),
            )
          ],
        ),
      )),
    );
  }

  void _getPageIndex() async {
    await context.read<NotifyCubit>().getUserNotify(context).then((value) {
      setState(() {
        MainClass.currPageIndex =
            value.data!.where((x) => x.is_read == 0).isEmpty ? 0 : 6;
      });
    });
  }

  _getToPage(int index) async {
    BillPaysCubit cubit;
    switch (index) {
      case 0:
        MainClass.isDataLoaded = false;
        break;
      case 1:
        MainClass.isDataLoaded = false;
        break;
      case 2:
        MainClass.isDataLoaded = false;
        break;
      case 3:
        cubit = context.read<BillPaysCubit>();
        cubit.clearFilters(context);
        cubit.getBillPays(
          context,
        );

        break;
      case 4:
        MainClass.isDataLoaded = false;
        break;
      case 5:
        MainClass.isDataLoaded = false;
        break;
    }
    setState(() {
      MainClass.currPageIndex = index;
      MainClass.traderPageIndex = -1;
      MainClass.pageController.jumpToPage(
        MainClass.currPageIndex,
      );
      MainClass.isDataLoaded = false;
    });
  }
}

Widget _getPageIcon(int index, bool isSelected, int size) {
  switch (index) {
    case 0:
      return SvgPicture.asset('assets/svgs/home_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
    case 1:
      return SvgPicture.asset('assets/svgs/trader_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
    case 2:
      return SvgPicture.asset('assets/svgs/driver_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
    case 4:
      return SvgPicture.asset('assets/svgs/billnet_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
    case 5:
      return SvgPicture.asset('assets/svgs/billnet_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
    default:
      return SvgPicture.asset('assets/svgs/billpay_icon.svg',
          width: size.w,
          height: size.h,
          colorFilter: ColorFilter.mode(
              !isSelected ? ColorManager.darkGrey : ColorManager.mainWhite,
              BlendMode.srcIn));
  }
}

String _getPageName(int index) {
  switch (index) {
    case 0:
      return 'الرئيسية';
    case 1:
      return 'التجار';
    case 2:
      return 'المندوبين';
    case 4:
      return 'مستخــلـص التجـــار';
    case 5:
      return 'مستخـلص المندوبين';
    default:
      return 'الفاتورة و المدفوعات';
  }
}
