import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/academy_images/presentation/manager/academy_images_cubit/academy_images_cubit.dart';
import 'package:open_file/open_file.dart';
import 'package:percent_indicator/flutter_percent_indicator.dart';

class DownloadImageButton extends StatelessWidget {
  const DownloadImageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyImagesCubit, AcademyImagesState>(
      buildWhen: (prev, curr) => curr is DownloadStatusChanged || curr is SelectedImageChanged,
      builder: (context, state) {
        final AcademyImagesCubit cubit = context.read<AcademyImagesCubit>();
        final String url = cubit.images[cubit.selectedIndex];
        final double? progress = cubit.getProgress(url);
        final String? filePath = cubit.getFilePath(url);
        final String? error = cubit.getError(url);

        if (filePath != null) {
          return GestureDetector(
            onTap: () => OpenFile.open(filePath),
            child: Container(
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
            ),
          );
        }

        if (error != null) {
          ToastHelper.showErrorToast(error);
          return SvgPicture.asset(
            AppSvgs.closeCircle,
            width: 28.w,
            colorFilter: ColorFilter.mode(
              DynamicColors.icon(context),
              BlendMode.srcIn,
            ),
          );
        }

        if (progress != null) {
          return CircularPercentIndicator(
            radius: 14.r,
            lineWidth: 2.w,
            percent: progress.clamp(0.0, 1.0),
            progressColor: AppColors.greenBrand,
          );
        }

        return GestureDetector(
          onTap: () => cubit.downloadImage(url),
          child: SvgPicture.asset(
            AppSvgs.documentDownload,
            width: 24.w,
            height: 24.h,
          ),
        );
      },
    );
  }
}
