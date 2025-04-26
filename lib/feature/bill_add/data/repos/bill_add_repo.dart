import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:flutter/material.dart';

import '../../../../core/networking/api_services/api_service_bill_add.dart';

class BillAddRepo {
  final ApiServiceBillAdd _apiService;
  BillAddRepo(this._apiService);

  Future<bool> addBillPay(BuildContext context, BillAddData data) async {
    try {
      return await _apiService.addBillPay(context, data).then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  updateBill(BuildContext context,
      {required int id, required BillAddData data}) {
    try {
      return _apiService
          .updateBill(context, id: id, data: data)
          .then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  deleteBillPay(BuildContext context, {required int id}) {
    try {
      return _apiService.deleteBillPay(context, id: id).then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  changeBillState(
    BuildContext context,
  ) async {
    try {
      return await _apiService.changeBillState(context).then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<bool> deleteBill(BuildContext context) async {
    try {
      return await _apiService.deleteBill(context).then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }
}
