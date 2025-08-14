import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/presentation/manager/filters_cubit/filters_cubit.dart';

class FilterPrice extends StatelessWidget {
  const FilterPrice({super.key});

  @override
  Widget build(BuildContext context) {
    final FiltersCubit cubit = context.read<FiltersCubit>();
    return BlocBuilder<FiltersCubit, FiltersState>(
      buildWhen: (previous, current) => current is PriceRangeUpdated,
      builder: (context, state) {
        final RangeValues rangeValues = cubit.selectedPriceRange;
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              RangeSlider(
                values: rangeValues,
                min: 0,
                max: 10000,
                divisions: 100,
                activeColor: AppColors.greenBrand,
                inactiveColor: DynamicColors.borderMediumGrey(context),
                onChanged: (RangeValues values) {
                  cubit.updatePriceRange(values);
                },
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppGradientText(
                      text: '${rangeValues.start.round()} ج.م',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.greenBrand,
                      ),
                    ),
                    Text(
                      '${rangeValues.end.round()} ج.م',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.greenBrand,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
