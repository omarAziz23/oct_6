import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/attachment_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class AttachmentListItem extends StatelessWidget {
  const AttachmentListItem({
    super.key,
    required this.index,
    required this.attachments,
  });

  final int index;
  final List<AttachmentModel> attachments;

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        final double? progress = cubit.downloadProgress[index];
        final String? filePath = cubit.downloadedFilePaths[index];
        final bool isDownloaded = filePath != null;
        return Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: DynamicColors.border(context)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  attachments[index].attachName,
                  style: TextStyles.styleH1Bold16(
                    context,
                    color: DynamicColors.textParagraph(context),
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _buildStatusIcon(context, progress, isDownloaded),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusIcon(BuildContext context, double? progress, bool isDownloaded) {
    if (progress != null) {
      return CircularPercentIndicator(
        radius: 13.r,
        lineWidth: 2.w,
        percent: progress.clamp(0.0, 1.0),
        progressColor: AppColors.greenBrand,
      );
    }

    if (isDownloaded) {
      return Container(
        padding: EdgeInsets.all(4.r),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.appGradient,
        ),
        child: Icon(
          Icons.check_rounded,
          size: 20.w,
          color: Theme.of(context).colorScheme.primary,
        ),
      );
    }

    return SvgPicture.asset(
      AppSvgs.documentDownload,
      width: 28.w,
      colorFilter: ColorFilter.mode(
        DynamicColors.icon(context),
        BlendMode.srcIn,
      ),
    );
  }
}
