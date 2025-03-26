import 'package:Orange_Express/core/wedgits/app_form_text_field.dart';
import 'package:Orange_Express/core/wedgits/app_line_widget.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/bill_footer_column.dart';
import 'package:Orange_Express/feature/billnets/UI/widgets/cust_details_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/Theming/styles.dart';
import '../../../../core/helpers/sizes_and_spaces.dart';
import 'bill_header_column.dart';

class BillNetTableWidget extends StatefulWidget {
  const BillNetTableWidget({Key? key}) : super(key: key);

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
              CustDetailsColumn(),
              BillHeaderColumn(),
              BillFooterColumn(),
            ],
          ),
        ),
      ),
    );
  }
}
