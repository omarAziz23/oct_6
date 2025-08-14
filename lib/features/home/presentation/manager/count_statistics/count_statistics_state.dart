part of 'count_statistics_cubit.dart';

@immutable
sealed class CountStatisticsState {}

final class CounterStatisticsInitial extends CountStatisticsState {}

final class CountStatisticsLoading extends CountStatisticsState {}

final class CountStatisticsSuccess extends CountStatisticsState {
  final CountStatistics countStatistics;

  CountStatisticsSuccess({required this.countStatistics});
}

final class CountStatisticsFailure extends CountStatisticsState {
  final String errorMessage;

  CountStatisticsFailure({required this.errorMessage});
}