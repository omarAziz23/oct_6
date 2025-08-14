import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:video_player/video_player.dart';

class LecturesVideoPlayer extends StatefulWidget {
  const LecturesVideoPlayer({super.key, required this.videoUrl});

  final String videoUrl;

  @override
  State<LecturesVideoPlayer> createState() => _LecturesVideoPlayerState();
}

class _LecturesVideoPlayerState extends State<LecturesVideoPlayer> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    try {
      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
      await _videoPlayerController.initialize();

      setState(() {
        _chewieController = ChewieController(
          videoPlayerController: _videoPlayerController,
          autoPlay: true,
          looping: true,
          aspectRatio: _videoPlayerController.value.aspectRatio,
          materialProgressColors: ChewieProgressColors(
            playedColor: AppColors.greenBrand,
            handleColor: AppColors.greenBrand,
            backgroundColor: Colors.grey[700]!,
            bufferedColor: Colors.grey,
          ),
          cupertinoProgressColors: ChewieProgressColors(
            playedColor: AppColors.greenBrand,
            handleColor: AppColors.greenBrand,
            backgroundColor: Colors.grey[700]!,
            bufferedColor: Colors.grey,
          ),
          showOptions: false,
        );
      });
    } catch (e) {
      setState(() {
        _isError = true;
      });
      log('حدث خطأ في تحميل الفيديو: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.h,
      color: Colors.black,
      child: Center(
        child: _isError
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10.h,
                children: [
                  Icon(Icons.error, color: AppColors.greenBrand, size: 50.sp),
                  Text(
                    'فشل في تحميل الفيديو',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              )
            : _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized
                ? Center(
                    child: Chewie(
                      controller: _chewieController!,
                    ),
                  )
                : const CircularProgressIndicator(
                    color: AppColors.greenBrand,
                  ),
      ),
    );
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }
}
