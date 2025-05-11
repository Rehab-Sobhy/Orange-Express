import 'package:Orange_Express/feature/bill_pays/UI/widgets/billpays_search_widget.dart';
import 'package:Orange_Express/feature/bill_pays/UI/widgets/billpays_table_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/helpers/main_class.dart';
import '../data/models/bill_pays_response.dart';
import '../logic/cubit/bill_pays_cubit.dart';
import '../logic/states/bill_pays_states.dart';
import 'widgets/bollpays_footer_widget.dart';

class BillPaysPage extends StatefulWidget {
  const BillPaysPage({super.key});

  @override
  State<BillPaysPage> createState() => _BillPaysPageState();
}

class _BillPaysPageState extends State<BillPaysPage> {
  BillPaysCubit? cubit;
  @override
  void initState() {
    cubit = context.read<BillPaysCubit>();
    super.initState();
    setState(() {
      MainClass.perPage = 10;
      cubit!.clearFilters(context);
      cubit!.fromNet = false;
      MainClass.currGettingpage = 1;
      cubit!.getBillPays(
        context,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BillPayssearchWidget(),
            Expanded(
                child: BlocBuilder<BillPaysCubit, BillPaysStates>(
              builder: (context, state) => state is BillPaysStatesLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IntrinsicHeight(
                              child: BillPayssTableWidget(
                                billPaysResponse: cubit!.billpaysResponse ??
                                    BillPaysResponse(),
                              ),
                            ),
                            IntrinsicHeight(
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: ColorManager.mainWhite,
                                ),
                                child: BillPaysFooterWidget(
                                  billpaysResponse: cubit!.billpaysResponse ??
                                      BillPaysResponse(),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
            )),
          ]),
    );
  }
}
