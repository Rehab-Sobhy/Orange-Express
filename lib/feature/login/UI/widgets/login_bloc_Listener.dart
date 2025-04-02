import 'package:Orange_Express/core/helpers/extensions.dart';
import 'package:Orange_Express/feature/login/logic/state/login_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/Routing/routes.dart';
import '../../logic/cubit/login_cubit.dart';

class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override

/*************  ✨ Codeium Command ⭐  *************/
  ///
  /// Listens for [Loading], [Error] and [Success] states and
  /// shows a [CircularProgressIndicator] while loading.
  ///
  /// If there is an error, it shows a [SnackBar] with the error message.
  ///
  /// If the login is successful, it navigates to the home screen.
  ///
/******  a55f4163-ade5-4b2f-a360-298359803c07  *******/ Widget build(
      BuildContext context) {
    return BlocListener<LoginCubit, LogInStates>(
      listenWhen: (previous, current) =>
          current is LogInStatesLoading ||
          current is LogInStatesError ||
          current is LogInStatesSuccess,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
                context: context,
                builder: (context) =>
                    const Center(child: CircularProgressIndicator()));
          },
          error: (error) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('خطأ فى تسجيل الدخول'),
              ),
            );
          },
          success: (loginResponse) {
            context.pop();
            context.pushReplacementNamed(Routes.homeScreen);
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
