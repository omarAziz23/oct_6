import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/home/data/models/count_statistics.dart';
import 'package:october_6/features/home/presentation/manager/count_statistics/count_statistics_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/count_statistics/count_statistics_grid_item.dart';

class CountStatisticsBlocBuilder extends StatelessWidget {
  const CountStatisticsBlocBuilder({
    super.key,
    required this.index,
  });

  final int index;

  static const _titles = [
    'عدد البرامج التدريبية',
    'عدد سنوات الخبرة',
    'عدد الخريجين لدينا',
    'اعضاء هيئة التدريس',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CountStatisticsCubit, CountStatisticsState>(
      builder: (context, state) {
        return switch (state) {
          CountStatisticsLoading() => _buildLoading(),
          CountStatisticsSuccess() => _buildSuccess(state.countStatistics),
          CountStatisticsFailure() => _buildFailure(),
          _ => _buildPlaceHolder(),
        };
      },
    );
  }

  Widget _buildLoading() {
    return CountStatisticsGridItem(
      count: '0000', // Placeholder value
      title: _titles[index], isLoading: true,
    );
  }

  Widget _buildSuccess(final CountStatistics statistics) {
    final List<String> counts = [
      statistics.coursesCount.toString(),
      statistics.categoryCount.toString(),
      statistics.traineesCount.toString(),
      statistics.trainersCount.toString(),
    ];

    return CountStatisticsGridItem(
      count: counts[index],
      title: _titles[index],
    );
  }

  Widget _buildFailure() {
    return const CountStatisticsGridItem(
      count: '_',
      title: 'حدث خطأ',
    );
  }

  Widget _buildPlaceHolder() {
    return const CountStatisticsGridItem(
      count: '0',
      title: 'حدث خطأ',
    );
  }
}
