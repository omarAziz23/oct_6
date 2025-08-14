import 'dart:developer';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:video_player/video_player.dart';

class TrailerVideoPlayerBody extends StatefulWidget {
  const TrailerVideoPlayerBody({super.key, required this.videoUrl});

  final String videoUrl;

  @override
  State<TrailerVideoPlayerBody> createState() => _TrailerVideoPlayerBodyState();
}

class _TrailerVideoPlayerBodyState extends State<TrailerVideoPlayerBody> {
  late VideoPlayerController videoPlayerController;
  ChewieController? chewieController;
  bool isInitialized = false;

  @override
  void initState() {
    super.initState();
    initializePlayer();
  }

  Future<void> initializePlayer() async {
    try {
      videoPlayerController = VideoPlayerController.networkUrl(Uri.parse('https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4'));

      await videoPlayerController.initialize();

      chewieController = ChewieController(
        videoPlayerController: videoPlayerController,
        autoInitialize: true,
        errorBuilder: (context, errorMsg) => Center(
          child: Text('Error: $errorMsg'),
        ),
      );
      setState(() {
        isInitialized = true;
      });
    } catch (e) {
      log("Error initializing video player: $e");
    }
  }

  @override
  void dispose() {
    videoPlayerController.dispose();
    chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isInitialized) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.greenBrand,
        ),
      );
    }

    return Chewie(controller: chewieController!);
  }
}
