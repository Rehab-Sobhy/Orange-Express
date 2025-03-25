import 'package:flutter/material.dart';

class BillPayPage extends StatefulWidget {
  const BillPayPage({super.key});

  @override
  State<BillPayPage> createState() => _BillPayPageState();
}

class _BillPayPageState extends State<BillPayPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Bill Pay Page'),
      ),
    );
  }
}
