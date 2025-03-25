import 'package:Orange_Express/feature/traders/widgets/trader_footer_widget.dart';
import 'package:Orange_Express/feature/traders/widgets/trader_search_widget.dart';
import 'package:flutter/material.dart';

class TradersPage extends StatefulWidget {
  const TradersPage({super.key});

  @override
  State<TradersPage> createState() => _TradersPageState();
}

class _TradersPageState extends State<TradersPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TraderSearchWidget(),
              Expanded(child: Container()),
              TraderFooterWidget()
            ]),
      ),
    ));
  }
}
