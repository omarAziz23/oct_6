import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/presentation/manager/download_cubit/download_cubit.dart';
import 'package:open_file/open_file.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class DownloadDocument extends StatelessWidget {
  const DownloadDocument({
    super.key,
    required this.fileId,
  });

  final String fileId;

  @override
  Widget build(BuildContext context) {
    final DownloadCubit cubit = context.read<DownloadCubit>();
    return GestureDetector(
      onTap: () async {
        final currentState = cubit.state;

        if (currentState is DownloadInProgress) {
          return;
        }

        if (currentState is DownloadSuccess) {
          await OpenFile.open(currentState.path);
          return;
        }

        cubit.startDownload(fileId);
      },

      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.5.h),
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: const GradientBoxBorder(
            gradient: AppColors.appGradient,
          ),
        ),
        child: Row(
          children: [
            BlocBuilder<DownloadCubit, DownloadState>(
              builder: (context, state) {
                switch (state) {
                  case DownloadInProgress():
                    return CircularPercentIndicator(
                      radius: 14.r,
                      lineWidth: 2.w,
                      percent: state.progress.clamp(0.0, 1.0),
                      progressColor: AppColors.greenBrand,
                    );
                  case DownloadSuccess():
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
                  case DownloadFailure():
                    ToastHelper.showErrorToast(state.error);
                    return SvgPicture.asset(
                      AppSvgs.closeCircle,
                      width: 28.w,
                      colorFilter: ColorFilter.mode(
                        DynamicColors.icon(context),
                        BlendMode.srcIn,
                      ),
                    );
                  default:
                    return SvgPicture.asset(
                      AppSvgs.documentDownload,
                      width: 28.w,
                      colorFilter: ColorFilter.mode(
                        DynamicColors.icon(context),
                        BlendMode.srcIn,
                      ),
                    );
                }
              },
            ),
            16.horizontalSpace,
            Expanded(
              child: Text(
                cubit.getFileName(fileId),
                style: TextStyles.styleParagraphRegular14(context),
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.ltr,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
