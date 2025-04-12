import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/address_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/buttons_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/driver_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/notes_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/payment_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/sent_to_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/total_pay_row.dart';
import 'package:Orange_Express/feature/bill_add/UI/widgets/trader_cobone_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/Theming/colors.dart';
import '../../../core/Theming/styles.dart';
import '../logic/cubit/bill_add_cubit.dart';

class BillAddPage extends StatefulWidget {
  const BillAddPage({super.key});

  @override
  State<BillAddPage> createState() => _BillAddPageState();
}

class _BillAddPageState extends State<BillAddPage> {
  @override
  void initState() {
    super.initState();
    setState(() {
      if (MainClass.xNewBill) {
        context.read<BillAddCubit>().clearForm(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32.0, horizontal: 32.0),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إضافة فاتورة',
              style: TextStyles.headlineSmallDark(context).copyWith(
                  color: ColorManager.mainBlack, fontWeight: FontWeight.w500),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: context.read<BillAddCubit>().billAddFormKey,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            itemCount: 8,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              switch (index) {
                                case 0:
                                  return TraderCoboneRow();
                                case 1:
                                  return SentToRow();
                                case 2:
                                  return AddressRow();
                                case 3:
                                  return PaymentRow();
                                case 4:
                                  return DriverRow();
                                case 5:
                                  return NotesRow();
                                case 6:
                                  return TotalPayRow();

                                default:
                                  return ButtonsRow();
                              }
                            }),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ]),
    );
  }
}
