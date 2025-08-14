import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/manager/previous_requests_cubit/previous_requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/previous_requests/previous_requests_list.dart';

class PreviousRequestsBlocBuilder extends StatelessWidget {
  const PreviousRequestsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreviousRequestsCubit, PreviousRequestsState>(
      builder: (context, state) {
        switch (state) {
          case StudentRequestLoading():
            return _buildLoading();
          case StudentRequestSuccess():
            return _buildSuccess(context, state.studentRequestsResponse, isLoadingMore: false);
          case StudentRequestPaginationLoading():
            return _buildSuccess(context, state.studentRequestsResponse, isLoadingMore: true);
          case StudentRequestFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, StudentRequestsResponse response, {required bool isLoadingMore}) {
    final List<StudentRequestModel> requests = response.studentRequests;
    final PreviousRequestsCubit cubit = context.read<PreviousRequestsCubit>();
    if (requests.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppSvgs.noResult,
            width: 216.w,
            height: 100.h,
          ),
          16.verticalSpace,
          Text(
            'لا توجد طلبات',
            style: TextStyles.styleH1Bold16(context),
          ),
        ],
      );
    }

    final bool hasMore = response.hasPagination && response.nextPageUrl != null;

    return PreviousRequestsList(
      studentRequests: requests,
      loadMore: () {
        if (!isLoadingMore && hasMore) {
          cubit.getMoreRequests(
            request: StudentRequest(
              studentCode: cubit.studentCode,
              status: cubit.selectedRequestStatus,
            ),
            page: response.currentPage + 1,
          );
        }
      },
      isLoadingMore: isLoadingMore,
      hasMore: hasMore,
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
