import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';
import 'package:october_6/features/request/presentation/views/widgets/request/card_request/upload_card_photo_item.dart';

class CardPhotosGrid extends StatelessWidget {
  const CardPhotosGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final RequestsCubit cubit = context.read<RequestsCubit>();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cubit.cardTitles.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.25.h,
      ),
      itemBuilder: (context, index) {
        return BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is FilePickedUpdated,
          builder: (context, state) {
            final File? pickedFile = cubit.pickedCardPhotos[index];
            if (pickedFile != null) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(4.r),
                child: Image.file(pickedFile, fit: BoxFit.cover),
              );
            } else {
              return UploadCardPhotoItem(
                onTap: () => cubit.pickCardPhoto(index),
                title: cubit.cardTitles[index],
              );
            }
          },
        );
      },
    );
  }
}
