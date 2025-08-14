import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/chat/data/models/add_student_message/add_student_message_request.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/data/models/messages/message_request.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';
import 'package:october_6/features/chat/data/repo/chat_repo.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(this.repo) : super(ChatInitial()) {
    messageController = TextEditingController();
  }

  final ChatRepo repo;
  final String studentCode = SharedPrefHelper.getString(key: SharedPrefKeys.code);
  int currentPage = 1;
  bool hasMoreMessages = false;
  List<ChatMessagesModel> chatMessages = [];
  late final TextEditingController messageController;
  File? selectedFile;

  void reset() {
    currentPage = 1;
    hasMoreMessages = false;
    chatMessages = [];
    selectedFile = null;
    messageController.clear();
  }

  Future<void> getChannels() async {
    emit(ChannelsLoading());
    final result = await repo.getChannels(studentCode: studentCode);
    result.fold(
      (failure) => emit(ChannelsFailure(errorMessage: failure.errorMessage)),
      (channels) => emit(ChannelsSuccess(channels: channels)),
    );
  }

  Future<void> getMessages({required String channelId}) async {
    if (currentPage == 1) {
      chatMessages.clear();
      emit(ChatMessagesLoading());
    } else {
      emit(ChatMessagesPaginationLoading());
    }
    final result = await repo.getMessages(
      messageRequest: MessageRequest(studentCode: studentCode, channelId: channelId),
      page: currentPage.toString(),
    );
    result.fold(
      (failure) => emit(ChatMessagesFailure(errorMessage: failure.errorMessage)),
      (messages) {
        chatMessages.addAll(messages);
        hasMoreMessages = messages.length == 10;
        currentPage++;
        emit(ChatMessagesSuccess(messages: messages));
      },
    );
  }

  Future<void> addStudentMessage({required AddStudentMessageRequest messageRequest}) async {
    emit(AddStudentMessageLoading());
    final result = await repo.addStudentMessage(messageRequest: messageRequest);
    result.fold(
      (failure) => emit(AddStudentMessageFailure(errorMessage: failure.errorMessage)),
      (message) {
        emit(AddStudentMessageSuccess(message: message));
        chatMessages.add(message);
        emit(ChatMessagesSuccess(messages: chatMessages));
        selectedFile = null;
        messageController.clear();
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll, required String channelId}) {
    if (chatMessages.isEmpty) return;

    if (scroll <= 200 && hasMoreMessages && state is! ChatMessagesPaginationLoading) {
      currentPage++;
      getMessages(channelId: channelId);
    }
  }

  void pickFile(File file) {
    selectedFile = file;
    emit(FileUpdated());
  }

  void clearFile() {
    selectedFile = null;
    emit(FileUpdated());
  }

  @override
  Future<void> close() {
    messageController.dispose();
    return super.close();
  }
}
