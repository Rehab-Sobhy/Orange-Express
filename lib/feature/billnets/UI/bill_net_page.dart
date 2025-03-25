import 'package:flutter/material.dart';

class BillNetPage extends StatefulWidget {
  const BillNetPage({super.key});

  @override
  State<BillNetPage> createState() => _BillNetPageState();
}

class _BillNetPageState extends State<BillNetPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('BillNet Page'),
      ),
    );
  }
}
