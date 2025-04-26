import 'package:Orange_Express/feature/login/data/login_response.dart';
import 'package:Orange_Express/feature/login/logic/login_states.dart';
import 'package:Orange_Express/feature/settings/logic/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../core/helpers/main_class.dart';
import '../../notifications/logic/notify_cubit.dart';
import '../data/logIn_repo.dart';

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
      MainClass.currUserToken = logInResponse?.token;
      try {
        var settingCubit = context.read<SettingsCubit>();
        await settingCubit.getSettings(context).then((value) {
          if (value.status == true) {
            MainClass.currUserImage = value.data!["settings"]['icon'] ?? "";
            settingCubit.logoLink = value.data!["settings"]['icon'] ?? "";
            settingCubit.nameController.text =
                value.data!["settings"]['name'] ?? "";
            settingCubit.phoneController.text = value.data!["phone"] ?? "";
            settingCubit.addressController.text =
                value.data!["settings"]['address'] ?? "";
            settingCubit.phoneNumbersController.text =
                value.data!["settings"]['phone_numbers'] ?? "";
            settingCubit.passController.text =
                value.data!["settings"]['password'] ?? "";
          }
        });
      } catch (e) {
        print(e);
        MainClass.showMessageSnack(context, 'خطأ في إستدعاء البيانات الأساسية',
            Colors.red, Colors.white);
      }
      try {
        context.read<NotifyCubit>().getUserNotify(context);
      } catch (e) {
        print(e);
      }
      emit(LogInStates.success(logInResponse!));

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
