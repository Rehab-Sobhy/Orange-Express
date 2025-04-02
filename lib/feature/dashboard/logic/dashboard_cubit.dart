import 'package:Orange_Express/feature/dashboard/data/models/dashboard_response.dart';
import 'package:Orange_Express/feature/dashboard/logic/dashboard_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repos/dashboard_repo.dart';

class DashboardCubit extends Cubit<DashboardStates> {
  final DashboardRepo _dashboardRepo;
  DashboardCubit(this._dashboardRepo) : super(const DashboardStates.initial());

  DashboardResponse? dashboardResponse;

  Future getAlldashboard(BuildContext context, DateTime date) async {
    emit(const DashboardStates.loading());
    dashboardResponse =
        await _dashboardRepo.dashboard(date).then((value) => value.whenOrNull(
              success: (data) => data,
            ));
    try {
      emit(DashboardStates.success(dashboardResponse));
    } catch (e) {
      emit(DashboardStates.error(error: 'Error: $e'));
    }
  }
}
