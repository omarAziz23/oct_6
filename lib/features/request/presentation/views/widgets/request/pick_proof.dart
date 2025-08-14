import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/dotted_upload_container.dart';
import 'package:october_6/features/request/presentation/manager/requests_cubit/requests_cubit.dart';

class PickProof extends StatelessWidget {
  const PickProof({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ارفاق اثبات',
          style: TextStyles.styleH1Bold16(
            context,
            color: DynamicColors.textParagraph(context),
          ),
        ),
        8.verticalSpace,
        BlocBuilder<RequestsCubit, RequestsState>(
          buildWhen: (previous, current) => current is ProofPicked,
          builder: (context, state) {
            final RequestsCubit cubit = context.read<RequestsCubit>();
            if (cubit.selectedProof != null) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  border: Border.all(color: const Color(0xFFDCDCDE)),
                  color: const Color(0xFFFBFAFD),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(4.r)),
                  child: Image.file(
                    cubit.selectedProof!,
                  ),
                ),
              );
            } else {
              return DottedUploadContainer(
                onTap: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? pickedImage = await picker.pickImage(source: ImageSource.gallery);
                  if (pickedImage != null) {
                    File file = File(pickedImage.path);
                    cubit.pickProof(file);
                  }
                },
                title: 'ارفق الاثبات هنا',
              );
            }
          },
        ),
      ],
    );
  }
}
