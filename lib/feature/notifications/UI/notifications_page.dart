import 'package:Orange_Express/core/wedgits/app_line_widget.dart';
import 'package:Orange_Express/feature/notifications/logic/notify_cubit.dart';
import 'package:Orange_Express/feature/notifications/logic/notify_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    var cubit = context.read<NotifyCubit>();
    context.read<NotifyCubit>().getUserNotify(context).then((value) {
      setState(() {
        cubit.notificationsList = value.data!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Text(
                    'الاشعارات',
                    style: TextStyles.headlineLargeDark(context).copyWith(
                      fontWeight: FontWeight.w900,
                      color: ColorManager.mainBlack,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ),
              IconButton(
                  onPressed: () {
                    var cubit = context.read<NotifyCubit>();

                    cubit.setReadAll().then((value) {
                      cubit.getUserNotify(context).then((value) {
                        setState(() {
                          cubit.notificationsList = value.data!;
                        });
                      });
                    });
                  },
                  icon: const Icon(Icons.read_more,
                      size: 50, color: ColorManager.mainGreen))
            ],
          ),
          Expanded(
            child: BlocBuilder<NotifyCubit, NotifyStates>(
              builder: (context, state) => state is NotifyStatesLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 20.0,
                                      ),
                                      child: Row(
                                        children: [
                                          // CircleAvatar(
                                          //   backgroundImage: const NetworkImage(
                                          //       'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500'),
                                          //   radius: 26.r,
                                          // ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                    context
                                                        .read<NotifyCubit>()
                                                        .notificationsList[
                                                            index]
                                                        .title!,
                                                    style: TextStyles
                                                            .headlineMediumDark(
                                                                context)
                                                        .copyWith(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: const Color
                                                                .fromRGBO(33,
                                                                33, 33, 1))),
                                                Text(
                                                    context
                                                        .read<NotifyCubit>()
                                                        .getCurrDateStr(context
                                                            .read<NotifyCubit>()
                                                            .notificationsList[
                                                                index]
                                                            .created_at!),
                                                    style: TextStyles
                                                            .titleLargeDark(
                                                                context)
                                                        .copyWith(
                                                            color: ColorManager
                                                                .subTitleColor)),
                                                Text(
                                                    context
                                                        .read<NotifyCubit>()
                                                        .notificationsList[
                                                            index]!
                                                        .message!,
                                                    style: TextStyles
                                                            .headlineSmallDark(
                                                                context)
                                                        .copyWith(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: ColorManager
                                                                .darkGrey)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  (context
                                              .read<NotifyCubit>()
                                              .notificationsList[index]
                                              .is_read! >
                                          0)
                                      ? SizedBox.shrink()
                                      : Container(
                                          width: 45.w,
                                          height: 35.h,
                                          decoration: BoxDecoration(
                                              color: ColorManager.mainGreen,
                                              borderRadius:
                                                  BorderRadius.circular(5.r)),
                                          child: Center(
                                              child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8.0),
                                            child: Text(
                                              'غير مقروءة',
                                              style: TextStyles.titleLargeDark(
                                                      context)
                                                  .copyWith(
                                                      color: ColorManager
                                                          .mainWhite),
                                            ),
                                          )),
                                        ),
                                ],
                              ),
                              AppLine(
                                width: double.infinity,
                                height: 1.h,
                              )
                            ]);
                      },
                      itemCount:
                          context.read<NotifyCubit>().notificationsList.length),
            ),
          )
        ],
      ),
    );
  }
}
