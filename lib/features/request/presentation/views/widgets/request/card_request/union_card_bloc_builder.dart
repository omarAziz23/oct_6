import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/card_request/select_union_card.dart';

class UnionCardBlocBuilder extends StatelessWidget {
  const UnionCardBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RequestsCubit, RequestsState>(
      buildWhen: (previous, current) => current is UnionCardsLoading || current is UnionCardsSuccess || current is UnionCardsFailure,
      builder: (context, state) {
        if (state is UnionCardsLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.greenBrand,
            ),
          );
        } else if (state is UnionCardsSuccess) {
          return SelectUnionCard(cards: state.unionCards);
        } else if (state is UnionCardsFailure) {
          return Center(
            child: Text(
              state.errorMessage,
              style: TextStyles.styleH1Bold16(context),
              textAlign: TextAlign.center,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
