import 'package:Orange_Express/feature/bill_add/UI/widgets/search_dialog_widget.dart';
import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/Theming/styles.dart';
import '../../data/models/bill_add_response.dart';
import '../../data/repos/bill_add_repo.dart';
import '../state/bill_add_states.dart';

class BillAddCubit extends Cubit<BillAddStates> {
  final BillAddRepo _billAddRepo;
  BillAddCubit(this._billAddRepo) : super(const BillAddStates.initial());
  var billAddFormKey = GlobalKey<FormState>();
  BillAddResponse? billAddResponse;

  int? vendorId;
  int? driverId;

  var searchController = TextEditingController();
  var emaraController = TextEditingController();
  var vendorController = TextEditingController();
  var driverController = TextEditingController();
  var billDateController = TextEditingController();
  var totalController = TextEditingController();
  var orderFeeController = TextEditingController();
  var deliveryController = TextEditingController();
  var recieverController = TextEditingController();
  var areaController = TextEditingController();
  var notesController = TextEditingController();
  var recieverPhoneController = TextEditingController();
  var cobonNumberController = TextEditingController();
  var driverNameController = TextEditingController();

  Future<bool> addBillPay(
    BuildContext context,
    BillAddData data,
  ) async {
    emit(const BillAddStates.loading());
    try {
      emit(BillAddStates.success(billAddResponse));
      return await _billAddRepo
          .addBillPay(context, data)
          .then((value) => value);
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> updateBillPay(BuildContext context,
      {required int id, required BillAddData data}) async {
    emit(const BillAddStates.loading());
    try {
      await _billAddRepo
          .updateBill(context, id: id, data: data)
          .then((value) => value);
      emit(BillAddStates.success(billAddResponse));
      return true;
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> deleteBillPay(BuildContext context, {required int id}) async {
    emit(const BillAddStates.loading());
    try {
      emit(BillAddStates.success(billAddResponse));
      return await _billAddRepo
          .deleteBillPay(context, id: id)
          .then((value) => value);
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }

  dynamic showSearchDialog(
      BuildContext context, String searchIn, List<dynamic> searchList) async {
    List emaratSearchList = [
      'عجمان',
      'رأس الخيمة',
      'الفجيرة',
      'أم القيوين',
      'دبي',
      'أبو ظبي',
      'الشارقة'
    ];
    return await showDialog(
        context: context,
        builder: (context) => Directionality(
            textDirection: TextDirection.rtl,
            child: AlertDialog(
              title: Text('قائمة $searchIn',
                  style: TextStyles.headlineLargeDark(context)),
              content: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.15.w,
                    height: MediaQuery.of(context).size.height * 0.5.h,
                    child: SearchDialogWidget(
                      searchIn: searchIn,
                    )),
              ),
              backgroundColor: ColorManager.mainWhite,
            ))).then((value) {
      if (value != null) {
        switch (searchIn) {
          case 'التجار':
            vendorId = value.id ?? 0;
            vendorController.text = value.name ?? '';
            break;
          case 'المندوبين':
            driverId = value.id;
            driverController.text = value.name;
            break;
          case 'الإمارات':
            emaraController.text = value;
            break;
        }
      }
    });
  }

  void countCost() {
    emit(const BillAddStates.loading());
    try {
      totalController.text = (int.parse(deliveryController.text == ''
                  ? '0'
                  : deliveryController.text) +
              int.parse(orderFeeController.text == ''
                  ? '0'
                  : orderFeeController.text))
          .toString();
      emit(BillAddStates.success(billAddResponse));
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
    }
  }

  void clearForm(BuildContext context) {
    vendorId = null;
    driverId = null;
    emaraController.clear();
    vendorController.clear();
    driverController.clear();
    billDateController.text = DateTime.now().toString().substring(0, 10);
    totalController.clear();
    orderFeeController.clear();
    deliveryController.clear();
    recieverController.clear();
    areaController.clear();
    notesController.clear();
    recieverPhoneController.clear();
    cobonNumberController.clear();
    driverNameController.clear();
  }

  changeBillState(BuildContext context) async {
    emit(const BillAddStates.loading());
    try {
      bool result =
          await _billAddRepo.changeBillState(context).then((value) => value);
      emit(BillAddStates.success(billAddResponse));
      return result;
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> deleteBill(BuildContext context) async {
    emit(const BillAddStates.loading());
    try {
      bool result =
          await _billAddRepo.deleteBill(context).then((value) => value);
      emit(BillAddStates.success(result));
      return result;
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }
}
