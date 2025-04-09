import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_footer_column.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/cust_details_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/Theming/colors.dart';
import '../../../bill_add/logic/cubit/bill_add_cubit.dart';
import 'bill_header_column.dart';

class BillNetTableWidget extends StatefulWidget {
  final int? index;
  const BillNetTableWidget({
    super.key,
    required this.index,
  });

  @override
  State<BillNetTableWidget> createState() => _BillNetTableWidgetState();
}

class _BillNetTableWidgetState extends State<BillNetTableWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 5,
        color: ColorManager.mainWhite,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustDetailsColumn(
                index: widget.index,
              ),
              BillHeaderColumn(
                index: widget.index,
              ),
              BillFooterColumn(
                index: widget.index,
                notes: context
                    .read<BillPaysCubit>()
                    .billpaysResponse!
                    .data![widget.index!]
                    .notes,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
