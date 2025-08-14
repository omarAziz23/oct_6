import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:open_file/open_file.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class AttachmentContainer extends StatelessWidget {
  const AttachmentContainer({
    super.key,
    required this.attachment,
    this.fileName,
    this.readOnly = false,
  });

  /// The attachment can be a [File] (local) or a [String] (API URL).
  final dynamic attachment;
  final String? fileName;
  final bool readOnly;

  /// Returns the attachment's path as a [String].
  String getAttachmentPath() {
    if (attachment is File) {
      return (attachment as File).path;
    } else if (attachment is String) {
      return attachment as String;
    }
    return '';
  }

  /// Extracts the file extension in lowercase.
  String getFileExtension(String filePath) {
    return filePath.split('.').last.toLowerCase();
  }

  /// Helper methods to check file type.
  bool isImage(String ext) => ['png', 'jpg', 'jpeg', 'gif', 'webp'].contains(ext);

  bool isVideo(String ext) => ['mp4', 'mov', 'avi', 'mkv', 'flv'].contains(ext);

  bool isAudio(String ext) => ['mp3', 'wav', 'aac', 'ogg'].contains(ext);

  bool isDocument(String ext) => ['doc', 'docx', 'txt', 'rtf'].contains(ext);

  bool isSpreadsheet(String ext) => ['xls', 'xlsx', 'csv'].contains(ext);

  bool isPresentation(String ext) => ['ppt', 'pptx'].contains(ext);

  bool isArchive(String ext) => ['zip', 'rar', '7z', 'tar'].contains(ext);

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();

    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        final bool canDownload = !readOnly && attachment != null;
        final String? localPath = canDownload ? cubit.downloadedFiles[attachment!] : null;
        final double? progress = canDownload ? cubit.fileDownloadProgress[attachment!] : null;
        final bool isDownloaded = localPath != null;
        return GestureDetector(
          onTap: () async {
            if (!canDownload) return;
            if (isDownloaded) {
              await OpenFile.open(localPath);
            } else {
              await cubit.downloadFile(
                fileName: fileName!,
                url: attachment!,
              );
            }
          },
          child: Container(
            height: 204.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              border: Border.all(color: const Color(0xFFDCDCDE)),
              color: const Color(0xFFFBFAFD),
            ),
            child: Column(
              children: [
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(4.r)),
                      child: _buildPreview(context),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Row(
                    children: [
                      if (canDownload) ...[
                        _buildStatusIcon(context, progress, isDownloaded),
                        8.horizontalSpace,
                      ],
                      Expanded(
                        child: Text(
                          attachmentName(),
                          style: TextStyles.styleParagraphRegular14(
                            context,
                            color: DynamicColors.textParagraph(context),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPreview(BuildContext context) {
    final filePath = getAttachmentPath();
    final extension = getFileExtension(filePath);

    if (isImage(extension)) {
      return attachment is File
          ? Image.file(
              attachment as File,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            )
          : AppCachedNetworkImage(imgUrl: filePath);
    } else if (extension == 'pdf') {
      return _buildIconPreview(
        context,
        icon: Icons.picture_as_pdf_rounded,
        label: 'ملف PDF',
      );
    } else if (isVideo(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.video_collection_rounded,
        label: 'ملف فيديو',
      );
    } else if (isAudio(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.audiotrack,
        label: 'ملف صوتي',
      );
    } else if (isDocument(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.description,
        label: 'ملف مستند',
      );
    } else if (isSpreadsheet(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.table_chart,
        label: 'ملف جدول بيانات',
      );
    } else if (isPresentation(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.slideshow,
        label: 'ملف عرض تقديمي',
      );
    } else if (isArchive(extension)) {
      return _buildIconPreview(
        context,
        icon: Icons.archive,
        label: 'ملف مضغوط',
      );
    } else {
      return _buildIconPreview(
        context,
        icon: Icons.folder_rounded,
        label: 'ملف',
      );
    }
  }

  Widget _buildIconPreview(BuildContext context,
      {required IconData icon, required String label}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: DynamicColors.icon(context),
          size: 40.w,
        ),
        16.verticalSpace,
        Text(
          label,
          style: TextStyles.styleSubtitleMedium14(context),
        ),
      ],
    );
  }

  String attachmentName() {
    final filePath = getAttachmentPath();
    final segments = filePath.split(RegExp(r'[\\/]'));
    return segments.last;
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
