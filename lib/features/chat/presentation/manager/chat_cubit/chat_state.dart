part of 'chat_cubit.dart';

@immutable
sealed class ChatState {}

final class ChatInitial extends ChatState {}

final class FileUpdated extends ChatState {}

final class ChannelsLoading extends ChatState {}

final class ChannelsSuccess extends ChatState {
  final List<ChannelModel> channels;

  ChannelsSuccess({required this.channels});
}

final class ChannelsFailure extends ChatState {
  final String errorMessage;

  ChannelsFailure({required this.errorMessage});
}

final class ChatMessagesLoading extends ChatState {}

final class ChatMessagesPaginationLoading extends ChatState {}

final class ChatMessagesSuccess extends ChatState {
  final List<ChatMessagesModel> messages;

  ChatMessagesSuccess({required this.messages});
}

final class ChatMessagesFailure extends ChatState {
  final String errorMessage;

  ChatMessagesFailure({required this.errorMessage});
}

final class AddStudentMessageLoading extends ChatState {}

final class AddStudentMessageSuccess extends ChatState {
  final ChatMessagesModel message;

  AddStudentMessageSuccess({required this.message});
}

final class AddStudentMessageFailure extends ChatState {
  final String errorMessage;

  AddStudentMessageFailure({required this.errorMessage});
}
