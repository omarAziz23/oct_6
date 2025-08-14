import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';

class ChatFullImageView extends StatelessWidget {
  const ChatFullImageView({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const CustomAppBar(title: ''),
      body: Center(
        child: AppCachedNetworkImage(
          imgUrl: imageUrl,
          fullImgUrl: imageUrl,
          width: 393.w,
          height: 393.h,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
