import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/chat_repository.dart';
import '../data_sources/remote.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl extends ChatRepository {

  final ChatRemoteDataSources remoteDataSource;
  ChatRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<DioException, bool>> createMessage(Map<String, dynamic> data) async {
    return await remoteDataSource.createMessage(data);
  }

  @override
  Future<Either<DioException, ChatModel>> getChatDetails(Map<String, dynamic> data) async {
    return await remoteDataSource.getChatDetails(data);
  }

  @override
  Future<Either<DioException, List<ChatModel>>> getChats(Map<String, dynamic> data) async {
    return await remoteDataSource.getChats(data);
  }

}
