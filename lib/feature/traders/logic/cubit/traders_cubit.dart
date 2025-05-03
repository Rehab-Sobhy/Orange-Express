import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/feature/traders/data/models/traders_response.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/main_class.dart';
import '../../data/repos/traders_repo.dart';
import '../states/traders_states.dart';

class TradersCubit extends Cubit<TradersStates> {
  final TradersRepo _tradersRepo;
  TradersCubit(this._tradersRepo) : super(const TradersStates.initial());

  var nameController = TextEditingController();

  var phoneController = TextEditingController();

  TradersResponse? tradersResponse;

  var passController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  Future<TradersResponse> getTraders(
      BuildContext context, int page, String search) async {
    emit(const TradersStates.loading());
    tradersResponse = await _tradersRepo
        .traders(MainClass.perPage, page, search)
        .then((value) => value.whenOrNull(
              success: (data) => data,
            ));
    try {
      emit(TradersStates.success(tradersResponse));
      return tradersResponse!;
    } catch (e) {
      if (e is DioException) {
        MainClass.showErrorMessageDialog(
          context,
          MainClass.screenNames[2],
          e.message!,
          ColorManager.statusRed,
          ColorManager.statusRed,
        );
        emit(TradersStates.error(error: 'Error: $e'));
        return tradersResponse!;
      }

      return tradersResponse!;
    }
  }

  Future<bool> addTrader(BuildContext context,
      {required String name,
      required String phone,
      required String pass}) async {
    emit(const TradersStates.loading());
    try {
      emit(TradersStates.success(tradersResponse));
      return await _tradersRepo
          .addTrader(context, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      emit(TradersStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> updateTrader(BuildContext context,
      {required int id,
      required String name,
      required String phone,
      required String pass}) async {
    emit(const TradersStates.loading());
    try {
      emit(TradersStates.success(tradersResponse));
      return await _tradersRepo
          .updateTrader(context, id: id, name: name, phone: phone, pass: pass)
          .then((value) => value);
    } catch (e) {
      emit(TradersStates.error(error: 'Error: $e'));
      return false;
    }
  }

  Future<bool> deleteTrader(BuildContext context, {required int id}) async {
    emit(const TradersStates.loading());
    try {
      emit(TradersStates.success(tradersResponse));
      return await _tradersRepo
          .deleteTrader(context, id: id)
          .then((value) => value);
    } catch (e) {
      emit(TradersStates.error(error: 'Error: $e'));
      return false;
    }
  }

  void resetForm() {
    nameController.clear();
    phoneController.clear();
    passController.clear();
  }
}
