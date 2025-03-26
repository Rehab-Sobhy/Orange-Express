import 'package:Orange_Express/feature/drivers/UI/widgets/driver_footer_widget.dart';
import 'package:Orange_Express/feature/drivers/UI/widgets/driver_search_widget.dart';
import 'package:Orange_Express/feature/drivers/UI/widgets/drivers_table_widget.dart';
import 'package:flutter/material.dart';

class DriversPage extends StatefulWidget {
  const DriversPage({super.key});

  @override
  State<DriversPage> createState() => _DriversPageState();
}

class _DriversPageState extends State<DriversPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DriversearchWidget(),
            Expanded(child: DriversTableWidget()),
            DriverFooterWidget()
          ]),
    );
  }
}
