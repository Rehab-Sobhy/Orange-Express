import 'package:Orange_Express/feature/bill_pays/data/models/bill_pays_page_data.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_footer_column.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/cust_details_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/Theming/colors.dart';
import 'bill_header_column.dart';

class BillNetTableWidget extends StatefulWidget {
  final int? index;
  final BillPaysPageData? item;
  final bool? isTrader;
  const BillNetTableWidget({
    super.key,
    required this.index,
    required this.item,
    required this.isTrader,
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
                isTrader: widget.isTrader!,
              ),
              BillHeaderColumn(
                index: widget.index,
              ),
              BillFooterColumn(
                index: widget.index,
                item: context
                    .read<BillPaysCubit>()
                    .billpaysResponse!
                    .data![widget.index!],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
