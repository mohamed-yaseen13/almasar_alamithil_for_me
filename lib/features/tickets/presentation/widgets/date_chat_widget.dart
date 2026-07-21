import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../domain/entities/ticket_message_entity.dart';

class TicketDateChatWidget extends StatelessWidget {
  const TicketDateChatWidget({super.key, required this.messageEntity});
  final TicketMessageEntity messageEntity;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: context.colors.onSurface.withAlpha(20),
      ),
      padding: EdgeInsets.symmetric(horizontal: .04.sw, vertical: .005.sh),
      margin: EdgeInsets.symmetric(vertical: .01.sh),
      child: Text(
        messageEntity.createdAt.toLocal().toString().split(' ').first,
        style: context.text.bodySmall!.copyWith(fontSize: 14.sp),
      ),
    );
  }
}
