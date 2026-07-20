import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/helper_function/navigation.dart';
import '../provider/ticket_message_provider.dart';

class TicketMessageTitleWidget extends StatelessWidget {
  const TicketMessageTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    TicketMessageProvider ticketMessageProvider = Provider.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: .02.sw, vertical: .01.sh),
      decoration: BoxDecoration(color: context.colors.surface),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              navPop();
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: .02.sw),
              child: Icon(Icons.arrow_back_ios, size: .05.sw, color: context.colors.onSurface),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                (ticketMessageProvider.ticketEntity?.title) ?? "",
                maxLines: 1,
                style: context.text.bodyMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
