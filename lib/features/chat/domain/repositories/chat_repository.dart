import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/chat_entity.dart';

abstract class ChatRepository {
  Future<Either<DioException, ChatEntity>> getChatDetails(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, bool>> createMessage(Map<String, dynamic> data);
  Future<Either<DioException, List<ChatEntity>>> getChats(
    Map<String, dynamic> data,
  );
}
