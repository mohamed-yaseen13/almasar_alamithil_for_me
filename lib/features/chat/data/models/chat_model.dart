import 'package:almasar_alamithil/features/driver/data/models/driver_model.dart';
import '../../../../core/helper_function/convert.dart';
import '../../../auth/data/models/user_model.dart';
import '../../domain/entities/chat_entity.dart';
import 'message_model.dart';

class ChatModel extends ChatEntity {
  ChatModel({
    required super.id,
    required super.lastMessage,
    required super.messages,
    required super.date,
    required super.unReadCount,
    required super.userId,
    required super.orderId,
    required super.user,
    required super.driver,
  });

  factory ChatModel.fromJson(Map<String, dynamic> data) {
    MessageModel? lastMessage;
    if (data.containsKey('last_message') && data['last_message'] != null) {
      lastMessage = MessageModel.fromJson(data['last_message']);
    }

    List<MessageModel> messages = [];
    if (data.containsKey('messages') && data['messages'] != null) {
      for (var i in data['messages']) {
        messages.add(MessageModel.fromJson(i));
      }
    }
    UserModel? user = data.containsKey('user') && data['user'] != null
        ? UserModel.fromJson(data['user'])
        : null;
    DriverModel? driverModel =
        data.containsKey('driver') && data['driver'] != null
        ? DriverModel.fromJson(data['driver'])
        : null;

    return ChatModel(
      id: data['id'],
      userId: convertStringToInt(data['user_id']),
      orderId: convertStringToInt(data['order_id']),
      lastMessage: lastMessage,
      messages: messages,
      date: DateTime.parse(data['created_at']),
      user: user,
      driver: driverModel,
      unReadCount: convertStringToInt(data['un_read_count']),
    );
  }
}

class ChatAdModel extends ChatAdEntity {
  ChatAdModel({required super.id, required super.title, required super.type});
  factory ChatAdModel.fromJson(Map<String, dynamic> data) {
    return ChatAdModel(
      id: data['id'],
      title: data['title'],
      type: data['type'],
    );
  }
}
