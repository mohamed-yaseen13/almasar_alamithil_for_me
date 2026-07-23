import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/helper_function/api.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatRemoteDataSources {
  final ApiHandel apiHandel;
  ChatRemoteDataSources(this.apiHandel);
  Future<Either<DioException, ChatModel>> getChatDetails(Map<String, dynamic> data) async {
    var response = await apiHandel.post('get_chat_details', data);
    return response.fold((l) => Left(l), (r) {
      return Right(ChatModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, List<ChatModel>>> getChats(Map<String, dynamic> data) async {
    var response = await apiHandel.get('get_chats', data);
    return response.fold((l) => Left(l), (r) {
      List<ChatModel> list=[];
      for(var element in r.data['data']){
        list.add(ChatModel.fromJson(element));
      }
      return Right(list);
    });
  }


  Future<Either<DioException, bool>> createMessage(Map<String, dynamic> data) async {
    var response = await apiHandel.post('create_message', data);
    return response.fold((l) => Left(l), (r) {
      return Right(true);
    });
  }


}
