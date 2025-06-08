import 'package:Orange_Express/feature/bill_add/UI/widgets/search_dialog_widget.dart';
import 'package:Orange_Express/feature/bill_add/data/models/bill_add_data.dart';
import 'package:Orange_Express/feature/bill_pays/logic/cubit/bill_pays_cubit.dart';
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

  var searchTextController = TextEditingController();
  var emaraTextController = TextEditingController();
  var vendorTextController = TextEditingController();
  var billDateTextController = TextEditingController();
  var totalTextController = TextEditingController();
  var orderFeeTextController = TextEditingController();
  var deliveryTextController = TextEditingController();
  var recieverTextController = TextEditingController();
  var areaTextController = TextEditingController();
  var notesTextController = TextEditingController();
  var recieverPhoneTextController = TextEditingController();
  var cobonNumberTextController = TextEditingController();
  var driverNameTextController = TextEditingController();

  int currPayType = 0;
  int currIsFinished = 0;

  Future<bool> addBillPay(
    BuildContext context,
    BillAddData data,
  ) async {
    emit(const BillAddStates.loading());
    try {
      return await _billAddRepo.addBillPay(context, data).then((value) {
        if (value) {
          emit(BillAddStates.success(billAddResponse));
          return true;
        } else {
          emit(BillAddStates.error(error: 'Error'));

          return false;
        }
      });
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> updateBillPay(BuildContext context) async {
    emit(const BillAddStates.loading());
    try {
      await _billAddRepo.updateBill(context).then((value) => value);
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
      BuildContext context, int searchIn, List<dynamic> searchList) async {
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
              title: Text(
                  'قائمة ${(searchIn == 0) ? 'التجار' : (searchIn == 1) ? 'المندوبين' : 'الإمارات'}',
                  style: TextStyles.headlineLargeDark(context)),
              content: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.10.w,
                    height: MediaQuery.of(context).size.height * 0.80.h,
                    child: SearchDialogWidget(
                      searchIn: searchIn,
                    )),
              ),
              backgroundColor: ColorManager.mainWhite,
            ))).then((value) {
      if (value != null) {
        switch (searchIn) {
          case 0:
            vendorId = value.id ?? 0;
            vendorTextController.text = value.name ?? '';
            break;
          case 1:
            driverId = value.id;
            driverNameTextController.text = value.name;
            context.read<BillPaysCubit>().currentDriverName = value.name;
            break;
          default:
            emaraTextController.text = value;
            break;
        }
      }
    });
  }

  void countCost() {
    emit(const BillAddStates.loading());
    try {
      totalTextController.text = (int.parse(deliveryTextController.text == ''
                  ? '0'
                  : deliveryTextController.text) +
              int.parse(orderFeeTextController.text == ''
                  ? '0'
                  : orderFeeTextController.text))
          .toString();
      emit(BillAddStates.success(billAddResponse));
    } catch (e) {
      emit(BillAddStates.error(error: 'Error: $e'));
    }
  }

  void clearForm(BuildContext context) {
    vendorId = null;
    driverId = null;
    emaraTextController.clear();
    vendorTextController.clear();
    driverNameTextController.clear();
    billDateTextController.text = DateTime.now().toString().substring(0, 10);
    currPayType = 0;
    totalTextController.clear();
    orderFeeTextController.clear();
    deliveryTextController.clear();
    recieverTextController.clear();
    areaTextController.clear();
    notesTextController.clear();
    recieverPhoneTextController.clear();
    cobonNumberTextController.clear();
    driverNameTextController.clear();
    currIsFinished = 0;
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
