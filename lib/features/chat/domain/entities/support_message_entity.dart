import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:voice_message_package/voice_message_package.dart';

class SupportMessageEntity extends Equatable {
  final int id;
  final int supportId;
  final String type;
  final String message;
  final bool fromAdmin;
  final DateTime date;
  final bool isFile;
  final double? duration;
  final VoiceController? voiceController;

  const SupportMessageEntity({
    required this.id,
    required this.date,
    required this.type,
    required this.message,
    required this.isFile,
    required this.duration,
    required this.voiceController,
    required this.supportId,
    required this.fromAdmin,
  });

  @override
  List<Object?> get props => [id, type, fromAdmin, message, duration];

  bool fromMe() {
    return !fromAdmin;
  }

  ImageProvider imageProvider() {
    return (isFile
            ? FileImage(File(message))
            : CachedNetworkImageProvider(message))
        as ImageProvider;
  }
}
