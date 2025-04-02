import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/main_class.dart';
import '../../data/logIn_repo.dart';
import '../state/login_states.dart';

class LoginCubit extends Cubit<LogInStates> {
  final LogInRepo _logInRepo;
  LoginCubit(this._logInRepo) : super(const LogInStates.initial());

  var emailTextController = TextEditingController();
  var passwordTextController = TextEditingController();

  var logInFormKey = GlobalKey<FormState>();

  Future<String> getAlllogIn(
      BuildContext context, String email, String password) async {
    emit(const LogInStates.loading());
    final response = await _logInRepo.getUserLogIn(email, password);
    try {
      MainClass.currUserToken = response;
      emit(LogInStates.success(response));
      return MainClass.currUserToken ?? "";
    } catch (e) {
      emit(LogInStates.error(error: 'Error: $e'));
      return "";
    }
  }
}
