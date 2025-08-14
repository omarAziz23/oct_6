import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class DownloadAllAttachmentsButton extends StatelessWidget {
  const DownloadAllAttachmentsButton({
    super.key, required this.attachments,
  });
  final List<AttachmentModel> attachments;

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: InkWell(
        onTap: () => cubit.downloadAllAttachments(attachments),
        borderRadius: BorderRadius.circular(12.r),
        child: DottedBorder(
          padding: EdgeInsets.all(10.r),
          color: AppColors.greenBrand,
          dashPattern: const [6, 3],
          borderType: BorderType.RRect,
          radius: Radius.circular(12.r),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppSvgs.documentDownload,
                colorFilter: const ColorFilter.mode(
                  AppColors.greenBrand,
                  BlendMode.srcIn,
                ),
              ),
              8.horizontalSpace,
              AppGradientText(
                text: 'تحميل جميع المرفقات',
                style: TextStyles.styleH1Bold16(context),
              )
            ],
          ),
        ),
      ),
    );
  }
}
