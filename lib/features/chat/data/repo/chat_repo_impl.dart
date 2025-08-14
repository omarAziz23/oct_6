import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/chat/data/models/add_student_message/add_student_message_request.dart';
import 'package:october_6/features/chat/data/models/channel_model.dart';
import 'package:october_6/features/chat/data/models/messages/message_request.dart';
import 'package:october_6/features/chat/data/models/messages/message_response.dart';
import 'package:october_6/features/chat/data/repo/chat_repo.dart';

class ChatRepoImpl implements ChatRepo {
  final ApiService apiService;

  ChatRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<ChannelModel>>> getChannels({required String studentCode}) async {
    try {
      final response = await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.getChannels,
        data: {
          'student_code': studentCode,
        },
        customToken: '_633002641t7zAwTTtVk',
      );
      final List<ChannelModel> channels = ChannelModel.fromJsonList(response['data']);
      return Right(channels);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<ChatMessagesModel>>> getMessages({required MessageRequest messageRequest, required String page}) async {
    try {
      final response = await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.getMessages,
        data: messageRequest.toJson(),
        customToken: '_633002641t7zAwTTtVk',
        queryParameters: {
          'page': page,
        },
      );
      final List<ChatMessagesModel> messages = ChatMessagesModel.fromJsonList(response['data']['list']);
      return Right(messages);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, ChatMessagesModel>> addStudentMessage({required AddStudentMessageRequest messageRequest}) async {
    try {
      final response = await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.addStudentMessage,
        data: await messageRequest.toFormData(),
        customToken: '_633002641t7zAwTTtVk',
      );
      final ChatMessagesModel message = ChatMessagesModel.fromJson(response['data']);
      return Right(message);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
