import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../core/helpers/main_class.dart';
import '../data/models/notify_data_model.dart';
import '../data/models/notify_response.dart';
import '../data/notify_repo.dart';
import 'notify_states.dart';

class NotifyCubit extends Cubit<NotifyStates> {
  final NotifyRepo _NotifyRepo;
  NotifyCubit(this._NotifyRepo) : super(const NotifyStates.initial());

  var passwordTextController = TextEditingController();

  var NotifyFormKey = GlobalKey<FormState>();
  NotifyResponse? notifyResponse;
  List<NotifyDataModel> notificationsList = [];

  var phoneTextController = TextEditingController();

  var formKey = GlobalKey<FormState>();
  Future<NotifyResponse> getUserNotify(
    BuildContext context,
  ) async {
    emit(const NotifyStates.loading());

    try {
      await _NotifyRepo.getUserNotify().then((value) {
        notifyResponse = value.whenOrNull(success: (data) => data);
      });

      emit(NotifyStates.success(notifyResponse!));

      return notifyResponse ?? NotifyResponse();
    } catch (e) {
      MainClass.showMessageSnack(
          context, 'خطأ في البيانات حاول مرة أخرى', Colors.red, Colors.white);
      emit(NotifyStates.error(error: 'Error: $e'));
      return notifyResponse ?? NotifyResponse();
    }
  }

  Future<bool> setReadAll() async {
    try {
      return await _NotifyRepo.setReadAll().then((value) => value);
    } catch (e) {
      print(e);
      return false;
    }
  }

  String getCurrDateStr(String date) {
    var now = DateTime.parse(date);
    initializeDateFormatting("ar-SA", null);
    var formatter = DateFormat('hh:mm aa - dd MMMM yyyy', 'ar-SA');
    return formatter
        .format(now)
        .replaceAll('م', 'مساءاً')
        .replaceAll('ص', 'صباحاً');
  }
}
