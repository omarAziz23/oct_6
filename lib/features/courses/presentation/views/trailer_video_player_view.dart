import 'package:flutter/material.dart';
import 'package:october_6/features/courses/presentation/views/widgets/trailer/trailer_video_player_body.dart';

class TrailerVideoPlayerView extends StatelessWidget {
  const TrailerVideoPlayerView({super.key, required this.videoUrl});

  final String videoUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: TrailerVideoPlayerBody(videoUrl: videoUrl),
      ),
    );
  }
}
