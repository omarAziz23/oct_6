import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/home/data/models/count_statistics.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';

part 'count_statistics_state.dart';

class CountStatisticsCubit extends Cubit<CountStatisticsState> {
  CountStatisticsCubit(this.homeRepo) : super(CounterStatisticsInitial());
  final HomeRepo homeRepo;

  Future<void> getCountStatistics() async {
    emit(CountStatisticsLoading());
    final result = await homeRepo.getCountStatistics();
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(
          CountStatisticsFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
      (countStatistics) {
        if(isClosed) return;
        emit(
          CountStatisticsSuccess(
            countStatistics: countStatistics,
          ),
        );
      },
    );
  }
}
