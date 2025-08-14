import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/presentation/manager/chat_cubit/chat_cubit.dart';

class ChatRoomArgs {
  final ChannelModel channel;
  final ChatCubit cubit;

  ChatRoomArgs({required this.channel, required this.cubit});
}
