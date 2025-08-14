import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/arguments_models/request_model.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_action_body.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_header.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_info_card_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/request_title.dart';

class RequestBody extends StatelessWidget {
  const RequestBody({
    super.key,
    required this.studentRequestModel,
    required this.requestType,
  });

  final StudentRequestModel? studentRequestModel;
  final RequestType requestType;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.read<RequestsCubit>();

    return Column(
      children: [
        const RequestHeader(),
        Divider(
          color: DynamicColors.borderDarkGrey(context),
        ),
        RequestTitle(
          title: studentRequestModel?.type ?? cubit.category!.name,
          svg: studentRequestModel != null ? AppSvgs.menuBoard : cubit.category!.icon,
          isSvgNetwork: studentRequestModel == null,
        ),
        RequestInfoCardBlocBuilder(studentRequestModel: studentRequestModel),
        16.verticalSpace,
        BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is StudentInformationSuccess,
          builder: (context, state) {
            if (state is StudentInformationSuccess) {
              return RequestActionBody(
                requestType: requestType,
                studentRequestModel: studentRequestModel,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }
}
