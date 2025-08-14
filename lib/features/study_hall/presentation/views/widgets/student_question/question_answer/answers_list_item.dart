import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:open_file/open_file.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class AnswersListItem extends StatelessWidget {
  const AnswersListItem({
    super.key,
    required this.answerAttachment,
  });

  final String answerAttachment;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppCachedNetworkImage(
          imgUrl: answerAttachment,
          width: double.infinity,
          height: 205.h,
          borderRadiusValue: 16.r,
        ),
        BlocConsumer<StudyHallCubit, StudyHallState>(
          listener: (context, state) {
            if (state is FileDownloadFailure) {
              log(state.errorMessage);
              ToastHelper.showErrorToast(state.errorMessage);
            }
          },
          builder: (context, state) {
            final cubit = context.watch<StudyHallCubit>();
            final progress = cubit.fileDownloadProgress[answerAttachment];
            final isDownloaded = cubit.downloadedFiles.containsKey(answerAttachment);
            final localPath = cubit.downloadedFiles[answerAttachment];

            return Positioned(
              left: 8.w,
              top: 8.h,
              child: GestureDetector(
                onTap: () async {
                  if (isDownloaded) {
                    await OpenFile.open(localPath!);
                  } else {
                    await cubit.downloadFile(
                      fileName: answerAttachment.split('/').last,
                      url: answerAttachment,
                    );
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: DynamicColors.backgroundCard(context),
                  ),
                  child: _buildStatusIcon(context, progress, isDownloaded),
                ),
              ),
            );
          },
        ),
      ],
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
          size: 18.w,
          color: Theme.of(context).colorScheme.primary,
        ),
      );
    }

    return SvgPicture.asset(
      AppSvgs.documentDownload,
      width: 24.w,
      colorFilter: ColorFilter.mode(
        DynamicColors.iconsParagraph(context),
        BlendMode.srcIn,
      ),
    );
  }
}
