import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';

class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.isMine,
  });

  final ChatMessagesModel message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final Container avatar = Container(
      width: 32.w,
      height: 32.h,
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      padding: EdgeInsets.all(2.r),
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        shape: BoxShape.circle,
      ),
      child: AppCachedNetworkImage(
        fullImgUrl: isMine ? message.pictureFrom : message.pictureTo,
        imgUrl: isMine ? message.pictureFrom : message.pictureTo,
        borderRadius: BorderRadius.circular(32.r),
      ),
    );

    final Flexible bubble = Flexible(
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isMine ? AppColors.greenBrand : DynamicColors.background(context),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(24.r),
            topLeft: Radius.circular(isMine ? 24.r : 0.r),
            bottomLeft: Radius.circular(24.r),
            bottomRight: Radius.circular(isMine ? 0.r : 24.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.text.isNotEmpty)
              Text(
                message.text,
                style: TextStyles.styleParagraphRegular16(
                  context,
                  color: isMine ? Colors.white : DynamicColors.textParagraph(context),
                ),
                textAlign: isMine ? TextAlign.right : TextAlign.left,
              ),
            if (message.file.isNotEmpty)
              GestureDetector(
                onTap: () => context.pushNamed(
                  Routes.showChatFullImage,
                  arguments: message.file,
                ),
                child: AspectRatio(
                  aspectRatio: 4 / 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: AppCachedNetworkImage(
                      imgUrl: message.file,
                      fullImgUrl: message.file,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: isMine ? [avatar, bubble] : [bubble, avatar],
      ),
    );
  }
}
