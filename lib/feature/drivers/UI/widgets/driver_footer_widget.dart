import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/feature/drivers/data/models/driver_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/helpers/main_class.dart';
import '../../logic/cubit/drivers_cubit.dart';

class DriverFooterWidget extends StatelessWidget {
  final DriverResponse? driversResponse;
  const DriverFooterWidget({
    super.key,
    required this.driversResponse,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<DriversCubit>();
    if ((cubit.driversResponse!.data!.data!.isNotEmpty)) {
      return SizedBox(
        height: 50.h,
        child: Row(children: [
          Expanded(
            child: Text(
                'عرض ${cubit.driversResponse!.data!.from!} إلى ${cubit.driversResponse!.data!.to!} من ${cubit.driversResponse!.data!.total!} مدخلا',
                style: TextStyles.titleLargeDark(context)
                    .copyWith(color: ColorManager.subTitleColor)),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: <Widget>[
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: CircleAvatar(
                    backgroundColor: ColorManager.lightGrey,
                    radius: 16.r,
                    child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: InkWell(
                          onTap: () {
                            MainClass.showMessageSnack(context, 'لا يوجد',
                                Colors.red, ColorManager.mainWhite);
                          },
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: ColorManager.subTitleColor,
                            size: 18,
                          ),
                        )))),
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                    (cubit.driversResponse!.data!.current_page! -
                            cubit.driversResponse!.data!.last_page!) +
                        1,
                    (index) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: InkWell(
                            onTap: () {
                              MainClass.driverPageIndex = index;
                              context
                                  .read<DriversCubit>()
                                  .getDrivers(context, index + 1, '');
                            },
                            child: CircleAvatar(
                              backgroundColor:
                                  (driversResponse!.data!.current_page ==
                                          index + 1)
                                      ? ColorManager.mainGreen
                                      : ColorManager.mainWhite,
                              radius: 16.r,
                              child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text((index + 1).toString(),
                                      style: TextStyles.titleMediumDark(context)
                                          .copyWith(
                                              color: (driversResponse!
                                                          .data!.current_page ==
                                                      index + 1)
                                                  ? ColorManager.mainWhite
                                                  : ColorManager.mainBlack,
                                              fontWeight: FontWeight.w500))),
                            ),
                          ),
                        ))),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: CircleAvatar(
                    backgroundColor: ColorManager.lightGrey,
                    radius: 16.r,
                    child: InkWell(
                      onTap: () {
                        MainClass.showMessageSnack(
                          context,
                          'لا يوجد',
                          Colors.red,
                          ColorManager.mainWhite,
                        );
                      },
                      child: Icon(
                        Icons.arrow_forward_ios,
                        color: ColorManager.subTitleColor,
                        size: 18,
                      ),
                    ))),
          ]),
        ]),
      );
    } else {
      return Center(
          child: Text(
        'لا يوجد بيانات برجاء مراجعة عوامل البحث',
        style: TextStyles.titleLargeDark(context)
            .copyWith(color: ColorManager.subTitleColor),
      ));
    }
  }
}
