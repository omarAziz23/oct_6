import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_info_card.dart';

class RequestInfoCardBlocBuilder extends StatelessWidget {
  const RequestInfoCardBlocBuilder({super.key, required this.studentRequestModel});

  final StudentRequestModel? studentRequestModel;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.read<RequestsCubit>();
    return BlocConsumer<RequestsCubit, RequestsState>(
      listener: (context, state) {
        if (state is StudentInformationSuccess && cubit.isReasonsAvailable) {
          cubit.getRequestReasons(type: cubit.category!.id.toString());
        }
      },
      buildWhen: (previous, current) => current is StudentInformationSuccess || current is StudentInformationFailure || current is StudentInformationLoading,
      builder: (context, state) {
        switch (state) {
          case StudentInformationLoading():
            return _buildLoading(context);
          case StudentInformationSuccess():
            return RequestInfoCard(
              studentInfo: state.studentInformation,
              studentRequestModel: studentRequestModel,
            );
          case StudentInformationFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
