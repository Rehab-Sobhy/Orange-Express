import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/bill_pays_response.dart';
import '../../data/repos/bill_pays_repo.dart';
import '../states/bill_pays_states.dart';

class BillPaysCubit extends Cubit<BillPaysStates> {
  final BillPaysRepo _billpaysRepo;
  BillPaysCubit(this._billpaysRepo) : super(const BillPaysStates.initial());

  var nameController = TextEditingController();

  var phoneController = TextEditingController();

  var passwordController = TextEditingController();

  BillPaysResponse? billpaysResponse;

  var passController = TextEditingController();

  Future<BillPaysResponse> getBillPays(
      BuildContext context, int page, String search) async {
    emit(const BillPaysStates.loading());

    try {
      billpaysResponse = await _billpaysRepo
          .getBillpays(MainClass.perPage, page, search)
          .then((value) => value.whenOrNull(
                success: (data) => data,
              ));
      emit(BillPaysStates.success(billpaysResponse!));
      return billpaysResponse!;
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
    return billpaysResponse ?? BillPaysResponse();
  }
}
