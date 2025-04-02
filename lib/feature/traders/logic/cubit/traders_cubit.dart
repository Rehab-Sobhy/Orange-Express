import 'package:Orange_Express/feature/traders/data/models/traders_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/traders_repo.dart';
import '../states/traders_states.dart';

class TradersCubit extends Cubit<TradersStates> {
  final TradersRepo _tradersRepo;
  TradersCubit(this._tradersRepo) : super(const TradersStates.initial());

  TradersResponse? tradersResponse;

  Future getAlltraders(
      BuildContext context, int perPage, int page, String search) async {
    emit(const TradersStates.loading());
    tradersResponse = await _tradersRepo
        .traders(perPage, page, search)
        .then((value) => value.whenOrNull(
              success: (data) => data,
            ));
    try {
      emit(TradersStates.success(tradersResponse));
    } catch (e) {
      emit(TradersStates.error(error: 'Error: $e'));
    }
  }
}
