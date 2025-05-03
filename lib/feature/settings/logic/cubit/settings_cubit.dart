import 'dart:io';

import 'package:dio/dio.dart';
import 'package:filepicker_windows/filepicker_windows.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/helpers/main_class.dart';
import '../../data/models/setting_response.dart';
import '../../data/repos/settings_repo.dart';
import '../state/settings_states.dart';

class SettingsCubit extends Cubit<SettingsStates> {
  final SettingssRepo _SettingsRepo;
  SettingsCubit(this._SettingsRepo) : super(const SettingsStates.initial());

  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var addressController = TextEditingController();
  var phoneNumbersController = TextEditingController();
  var passController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  File? image;

  SettingResponse? settingResponse;

  String? logoLink = '';

  Future<SettingResponse> getSettings(
    BuildContext context,
  ) async {
    emit(const SettingsStates.loading());
    settingResponse =
        await _SettingsRepo.getSettings().then((value) => value.whenOrNull(
              success: (data) => data,
            ));
    image = null;
    nameController.text = settingResponse!.data!["settings"]['name'] ?? "";
    phoneController.text = settingResponse!.data!['phone'] ?? "";
    addressController.text =
        settingResponse!.data!["settings"]['address'] ?? "";
    phoneNumbersController.text =
        settingResponse!.data!["settings"]['phone_numbers'] ?? "";
    passController.text = settingResponse!.data!["settings"]['password'] ?? "";
    logoLink = settingResponse!.data!["settings"]['icon'] ?? '';
    try {
      emit(SettingsStates.success(settingResponse));
      return settingResponse!;
    } catch (e) {
      if (e is DioException) {
        MainClass.showErrorMessageDialog(
          context,
          MainClass.screenNames[2],
          e.message!,
          ColorManager.statusRed,
          ColorManager.statusRed,
        );
      }

      emit(SettingsStates.error(error: 'Error: $e'));
    }

    return settingResponse!;
  }

  Future<bool> updateSetting(BuildContext context,
      {required String name,
      required String phone,
      required String pass,
      required String address,
      required String phone_numbers,
      File? icon}) async {
    emit(const SettingsStates.loading());
    try {
      bool result = await _SettingsRepo.updateSettings(context,
              name: name,
              phone: phone,
              password: pass,
              address: address,
              phone_numbers: phone_numbers,
              icon: icon)
          .then((value) => value);
      emit(SettingsStates.success(true));
      return result;
    } catch (e) {
      emit(SettingsStates.error(error: 'Error: $e'));
      return false;
    }
  }

  void resetForm() {
    nameController.clear();
    phoneController.clear();
    passController.clear();
  }

  pickLogoImage() {
    final file = OpenFilePicker()
      ..filterSpecification = {
        'Images': '*.png;*.jpg;*.jpeg;*.gif;*.webp',
        'All Files': '*/*'
      }
      ..defaultFilterIndex = 0
      ..defaultExtension = 'png'
      ..title = 'حدد مسار اللوجو';

    image = file.getFile();
    emit(SettingsStates.success(image));
  }
}
