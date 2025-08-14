import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/create_request/request_category.dart';

class CreateRequestBody extends StatelessWidget {
  const CreateRequestBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: DynamicColors.divider(context),
        ),
        Expanded(
          child: BlocBuilder<RequestsCubit, RequestsState>(
            buildWhen: (previous, current) =>
                current is StudentRequestSuccess || current is StudentRequestFailure || current is StudentRequestLoading,
            builder: (context, state) {
              switch (state) {
                case StudentRequestLoading():
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.greenBrand,
                    ),
                  );
                case StudentRequestSuccess():
                  return ListView.separated(
                    itemBuilder: (context, index) {
                      return RequestCategory(
                        category: state.categories[index].category,
                        categories: state.categories[index].categories,
                      );
                    },
                    separatorBuilder: (_, __) => 16.verticalSpace,
                    itemCount: state.categories.length,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shrinkWrap: true,
                  );
                case StudentRequestFailure():
                  return Center(
                    child: Text(
                      state.errorMessage,
                      style: TextStyles.styleH1Bold16(context),
                      textAlign: TextAlign.center,
                    ),
                  );
                default:
                  return const SizedBox.shrink();
              }
            },
          ),
        ),
      ],
    );
  }
}
