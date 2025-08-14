import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/request/presentation/views/widgets/previous_requests/previous_requests_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/previous_requests/previous_requests_tabs.dart';

class PreviousRequestsBody extends StatelessWidget {
  const PreviousRequestsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: DynamicColors.divider(context),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const PreviousRequestsTabs(),
        ),
        const Expanded(
          child: PreviousRequestsBlocBuilder(),
        )
      ],
    );
  }
}

