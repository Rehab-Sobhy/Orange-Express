import 'package:Orange_Express/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/Routing/routes.dart';
import '../../logic/notify_cubit.dart';
import '../../logic/notify_states.dart';

class NotifyBlocListener extends StatelessWidget {
  const NotifyBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NotifyCubit, NotifyStates>(
      listenWhen: (previous, current) =>
          current is NotifyStatesLoading ||
          current is NotifyStatesError ||
          current is NotifyStatesSuccess,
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
          success: (NotifyResponse) {
            context.pop();
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
