import 'package:Orange_Express/feature/bill_pays/UI/widgets/billpays_search_widget.dart';
import 'package:Orange_Express/feature/bill_pays/UI/widgets/billpays_table_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
  @override
  void initState() {
    super.initState();
    setState(() {
      MainClass.perPage = 10;
      context.read<BillPaysCubit>().getBillPays(context, 1, '');
    });
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<BillPaysCubit>();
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
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BillPayssTableWidget(
                          billPaysResponse:
                              cubit.billpaysResponse ?? BillPaysResponse(),
                        ),
                        BillPaysFooterWidget(
                          billpaysResponse:
                              cubit.billpaysResponse ?? BillPaysResponse(),
                        )
                      ],
                    ),
            )),
          ]),
    );
  }
}
