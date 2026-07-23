import 'package:almasar_alamithil/features/driver/domain/entities/driver_entity.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/providers/profile/profile_provider.dart';
import '../../../language/presentation/provider/language_provider.dart';
import 'message_entity.dart';

class ChatEntity {
  int id;
  int userId;
  int orderId;
  MessageEntity? lastMessage;
  List<MessageEntity> messages;
  DateTime? date;
  UserEntity? user;
  DriverEntity? driver;
  int unReadCount;
  ChatEntity({
    required this.id,
    required this.userId,
    required this.lastMessage,
    required this.messages,
    required this.date,
    required this.orderId,
    required this.unReadCount,
    required this.user,
    required this.driver,
  });

  String type() {
    ProfileProvider auth = Provider.of(
      Constants.globalContext(),
      listen: false,
    );
    if (auth.userEntity == null) {
      return 'operator';
    }
    return 'user';
  }

  String lastMessageString() {
    if (unReadCount != 0) {
      return '+$unReadCount ${LanguageProvider.translate('chat', 'new_message')}';
    }
    if (lastMessage != null) {
      if (lastMessage!.type == 'text') {
        return lastMessage!.message;
      } else {
        return LanguageProvider.translate('chat', 'have_attachment');
      }
    }
    return '';
  }
}

class ChatAdEntity {
  final int id;
  final String title;
  final String type;
  ChatAdEntity({required this.id, required this.title, required this.type});
}
