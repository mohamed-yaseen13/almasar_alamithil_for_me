
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../core/Theme/app_theme.dart';
import '../../domain/entities/message_entity.dart';

class DateChatWidget extends StatelessWidget {
  const DateChatWidget({super.key, required this.messageEntity});
  final MessageEntity messageEntity;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: context.colors.onSurface.withAlpha(20),
      ),
      padding: EdgeInsets.symmetric(horizontal: .04.sw, vertical: .005.sh),
      margin: EdgeInsets.symmetric(vertical: .01.sh),
      child: Text(
        messageEntity.date.toLocal().toString().split(' ').first,
        style: context.text.bodyMedium,
      ),
    );
  }
}
