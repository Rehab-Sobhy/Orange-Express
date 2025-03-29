import 'package:Orange_Express/feature/billpays/UI/widgets/billpays_search_widget.dart';
import 'package:Orange_Express/feature/billpays/UI/widgets/billpays_table_widget.dart';
import 'package:flutter/material.dart';

import 'widgets/bollpays_footer_widget.dart';

class BillPaysPage extends StatefulWidget {
  const BillPaysPage({super.key});

  @override
  State<BillPaysPage> createState() => _BillPaysPageState();
}

class _BillPaysPageState extends State<BillPaysPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BillPayssearchWidget(),
            Expanded(child: BillPayssTableWidget()),
            BillPaysFooterWidget()
          ]),
    );
  }
}
