import 'package:Orange_Express/feature/login/data/login_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../../core/helpers/main_class.dart';
import '../../data/logIn_repo.dart';
import '../state/login_states.dart';

class LoginCubit extends Cubit<LogInStates> {
  final LogInRepo _logInRepo;
  LoginCubit(this._logInRepo) : super(const LogInStates.initial());

  var passwordTextController = TextEditingController();

  var logInFormKey = GlobalKey<FormState>();
  LogInResponse? logInResponse;

  var phoneTextController = TextEditingController();

  var formKey = GlobalKey<FormState>();
  Future<LogInResponse> logInUser(
      BuildContext context, String phone, String password) async {
    emit(const LogInStates.loading());

    try {
      await _logInRepo.getUserLogIn(phone, password).then((value) {
        logInResponse = value.whenOrNull(success: (data) => data);
      });
      emit(LogInStates.success(logInResponse!));
      MainClass.currUserToken = logInResponse?.token;
      return logInResponse ?? LogInResponse();
    } catch (e) {
      MainClass.showMessageSnack(
          context, 'خطأ في البيانات حاول مرة أخرى', Colors.red, Colors.white);
      emit(LogInStates.error(error: 'Error: $e'));
      return logInResponse ?? LogInResponse();
    }
  }

  String getCurrDateStr() {
    String currDateStr = '';
    var now = DateTime.now();
    initializeDateFormatting("ar-SA", null);
    var formatter = DateFormat('hh:mm aa - dd MMMM yyyy', 'ar-SA');

    currDateStr = formatter
        .format(now)
        .replaceAll('م', 'مساءاً')
        .replaceAll('ص', 'صباحاً');

    return currDateStr;
  }
}
