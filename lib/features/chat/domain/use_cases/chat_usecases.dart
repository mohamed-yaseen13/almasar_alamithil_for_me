import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../entities/chat_entity.dart';
import '../entities/message_entity.dart';
import '../repositories/chat_repository.dart';

class ChatUseCases {
  ChatRepository chatRepository;
  ChatUseCases(this.chatRepository);

  Future<Either<DioException, ChatEntity>> getChatDetails(Map<String, dynamic> data) async {
    return await chatRepository.getChatDetails(data);
  }

  Future<Either<DioException, bool>> createMessage(Map<String, dynamic> data) async {
    return await chatRepository.createMessage(data);
  }

  Future<Either<DioException, List<ChatEntity>>> getChats(Map<String, dynamic> data) async {
    return await chatRepository.getChats(data);
  }

}
