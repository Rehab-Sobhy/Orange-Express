import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/drivers/UI/widgets/driver_footer_widget.dart';
import 'package:Orange_Express/feature/drivers/UI/widgets/driver_search_widget.dart';
import 'package:Orange_Express/feature/drivers/UI/widgets/drivers_table_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../logic/cubit/drivers_cubit.dart';
import '../logic/states/drivers_states.dart';

class DriversPage extends StatefulWidget {
  const DriversPage({super.key});

  @override
  State<DriversPage> createState() => _DriversPageState();
}

class _DriversPageState extends State<DriversPage> {
  @override
  void initState() {
    MainClass.perPage = 10;
    setState(() {
      context.read<DriversCubit>().getDrivers(context, 0, '');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DriversearchWidget(),
            Expanded(child: BlocBuilder<DriversCubit, DriversStates>(
                builder: (context, state) {
              try {
                return state is DriversStatesLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DriversTableWidget(
                              driversResponse:
                                  context.read<DriversCubit>().driversResponse,
                            ),
                            DriverFooterWidget(
                              driversResponse:
                                  context.read<DriversCubit>().driversResponse,
                            )
                          ],
                        ),
                      );
              } catch (e) {
                return Center(
                    child: Text(
                  'خطأ فى استدعاء البيانات',
                  style: TextStyles.titleLargeDark(context)
                      .copyWith(color: ColorManager.statusRed),
                ));
              }
            })),
          ]),
    );
  }
}
