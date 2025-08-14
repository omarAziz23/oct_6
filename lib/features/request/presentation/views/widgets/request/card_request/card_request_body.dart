import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/card_request/upload_card_photos_grid.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/card_request/union_card_bloc_builder.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/send_request_button.dart';

class CardRequestBody extends StatelessWidget {
  const CardRequestBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RequestsCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر نوع الكارنيه',
          style: TextStyles.styleH1Bold16(context),
        ),
        16.verticalSpace,
        const UnionCardBlocBuilder(),
        16.verticalSpace,
        BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is UnionCardsSuccess,
          builder: (context, state) {
            if (state is UnionCardsSuccess) {
              return const CardPhotosGrid();
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
        SendRequestButton(
          onTap: () => cubit.validateAndSendCardRequest(),
        )
      ],
    );
  }
}
