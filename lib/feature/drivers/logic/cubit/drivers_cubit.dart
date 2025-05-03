import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/helpers/main_class.dart';
import '../../data/models/driver_response.dart';
import '../../data/repos/drivers_repo.dart';
import '../states/drivers_states.dart';

class DriversCubit extends Cubit<DriversStates> {
  final DriversRepo _driversRepo;
  DriversCubit(this._driversRepo) : super(const DriversStates.initial());

  var nameController = TextEditingController();

  var phoneController = TextEditingController();

  DriverResponse? driversResponse;

  var passController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  Future<DriverResponse> getDrivers(
      BuildContext context, int page, String search) async {
    emit(const DriversStates.loading());
    driversResponse = await _driversRepo
        .drivers(MainClass.perPage, page, search)
        .then((value) => value.whenOrNull(
              success: (data) => data,
            ));
    try {
      emit(DriversStates.success(driversResponse));
      return driversResponse!;
    } catch (e) {
      if (e is DioException) {
        MainClass.showErrorMessageDialog(
          context,
          MainClass.screenNames[2],
          e.message!,
          ColorManager.statusRed,
          ColorManager.statusRed,
        );
        emit(DriversStates.error(error: 'Error: $e'));
        return driversResponse!;
      }
    }
    if (driversResponse == null) {
      MainClass.currPageIndex = 0;
      MainClass.pageController.jumpTo(0);
    }
    return driversResponse!;
  }

  Future<bool> addDriver(BuildContext context,
      {required String name,
      required String phone,
      required String pass}) async {
    emit(const DriversStates.loading());
    try {
      emit(DriversStates.success(driversResponse));
      return await _driversRepo
          .addDriver(context, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      emit(DriversStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> updateDriver(BuildContext context,
      {required int id,
      required String name,
      required String phone,
      required String pass}) async {
    emit(const DriversStates.loading());
    try {
      emit(DriversStates.success(driversResponse));
      return await _driversRepo
          .updateDriver(context, id: id, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      emit(DriversStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> deleteDriver(BuildContext context, {required int id}) async {
    emit(const DriversStates.loading());
    try {
      emit(DriversStates.success(driversResponse));
      return await _driversRepo
          .deleteDriver(context, id: id)
          .then((value) => value);
    } catch (e) {
      emit(DriversStates.error(error: 'Error: $e'));
      return false;
    }
  }

  void resetForm() {
    nameController.clear();
    phoneController.clear();
    passController.clear();
  }
}
