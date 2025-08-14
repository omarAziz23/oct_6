import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/about/presentation/views/about/widgets/parteners_grid_bloc_builder.dart';

class Partners extends StatelessWidget {
  const Partners({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.primary,
      child: Column(
        children: [
          16.verticalSpace,
          Text(
            'شركاء النجاح',
            style: TextStyles.styleH1Bold24(context),
          ),
          16.verticalSpace,
          const PartenersGrid(),
          16.verticalSpace,
        ],
      ),
    );
  }
}
