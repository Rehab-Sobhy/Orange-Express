import 'package:Orange_Express/feature/traders/UI/widgets/trader_footer_widget.dart';
import 'package:Orange_Express/feature/traders/UI/widgets/trader_search_widget.dart';
import 'package:Orange_Express/feature/traders/UI/widgets/traders_table_widget.dart';
import 'package:flutter/material.dart';

class TradersPage extends StatefulWidget {
  const TradersPage({super.key});

  @override
  State<TradersPage> createState() => _TradersPageState();
}

class _TradersPageState extends State<TradersPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TraderSearchWidget(),
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [TradersTableWidget(), TraderFooterWidget()],
            )),
          ]),
    );
  }
}
