import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/data/models/union_card_model.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/custom_radio_button.dart';

class SelectUnionCard extends StatelessWidget {
  const SelectUnionCard({
    super.key,
    required this.cards,
  });

  final List<UnionCardModel> cards;

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.watch<RequestsCubit>();
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.h,
        alignment: WrapAlignment.start,
        crossAxisAlignment: WrapCrossAlignment.start,
        children: cards.map(
          (card) {
            return BlocBuilder<RequestsCubit, RequestsState>(
              buildWhen: (previous, current) => current is UnionCardsSelected,
              builder: (context, state) {
                return CustomRadioButton(
                  onTap: () {
                    if (cubit.selectedUnionCard?.id != card.id) {
                      cubit.selectUnionCard(card);
                    }
                  },
                  isSelected: cubit.selectedUnionCard?.id == card.id,
                  title: card.name,
                );
              },
            );
          },
        ).toList(),
      ),
    );
  }
}
