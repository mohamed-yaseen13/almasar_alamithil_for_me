import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:voice_message_package/voice_message_package.dart';
import '../../../../core/constants/constants.dart';
import '../../presentation/provider/message_provider.dart';

class MessageEntity extends Equatable {
  final int id;
  final int chatId;
  final String? type;
  final String? sender;
  final String message;
  final DateTime date;
  final bool isFile;
  final double? fileSize;
  final double? duration;
  final VoiceController? voiceController;

  const MessageEntity({
    required this.id,
    required this.date,
    required this.type,
    required this.sender,
    required this.message,
    required this.isFile,
    required this.fileSize,
    required this.duration,
    required this.voiceController,
    required this.chatId,
  });

  @override
  List<Object?> get props => [id, sender, type, message, chatId];

  bool fromMe() {
    String type =
        Constants.globalContext().read<MessageProvider>().chatEntity?.type() ??
        "user";
    return sender == type;
  }

  ImageProvider imageProvider() {
    return (isFile
            ? FileImage(File(message))
            : CachedNetworkImageProvider(message))
        as ImageProvider;
  }
}
