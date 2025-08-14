import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/chat/data/models/add_student_message/add_student_message_request.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/data/models/messages/message_request.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';

abstract class ChatRepo {
  Future<Either<Failure, List<ChannelModel>>> getChannels({required String studentCode});
  Future<Either<Failure, List<ChatMessagesModel>>> getMessages({required MessageRequest messageRequest,required String page});
  Future<Either<Failure, ChatMessagesModel>> addStudentMessage({required AddStudentMessageRequest messageRequest});
}
