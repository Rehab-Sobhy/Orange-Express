import 'package:Orange_Express/core/Theming/styles.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/traders/UI/widgets/trader_footer_widget.dart';
import 'package:Orange_Express/feature/traders/UI/widgets/trader_search_widget.dart';
import 'package:Orange_Express/feature/traders/UI/widgets/traders_table_widget.dart';
import 'package:Orange_Express/feature/traders/logic/states/traders_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/Theming/colors.dart';
import '../logic/cubit/traders_cubit.dart';

class TradersPage extends StatefulWidget {
  const TradersPage({super.key});

  @override
  State<TradersPage> createState() => _TradersPageState();
}

class _TradersPageState extends State<TradersPage> {
  @override
  void initState() {
    MainClass.perPage = 10;
    super.initState();
    setState(() {
      context.read<TradersCubit>().getTraders(context, 0, '');
    });
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<TradersCubit>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TraderSearchWidget(),
            BlocBuilder<TradersCubit, TradersStates>(
              builder: (context, state) {
                try {
                  return state is TradersStatesLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Expanded(
                          child: cubit.tradersResponse!.data!.data != null
                              ? SingleChildScrollView(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TradersTableWidget(
                                          tradersResponse:
                                              cubit.tradersResponse),
                                      TraderFooterWidget(
                                          tradersResponse:
                                              cubit.tradersResponse)
                                    ],
                                  ),
                                )
                              : const Center(child: Text('لا يوجد بيانات')));
                } catch (e) {
                  return Center(
                      child: Text(
                    'خطأ فى استدعاء البيانات',
                    style: TextStyles.headlineMediumDark(context).copyWith(
                      color: ColorManager.statusRed,
                    ),
                  ));
                }
              },
            ),
          ]),
    );
  }
}
