
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_lotties.dart';
import '../../../../core/helper_function/helper_function.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/ticket_message_provider.dart';
import '../widgets/message_title_widget.dart';
import '../widgets/tickets_messages_widget.dart';
import '../widgets/tickets_send_message_widget.dart';

class TicketMessagePage extends StatelessWidget {
  const TicketMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    TicketMessageProvider ticketMessageProvider = Provider.of(context);
    if (ticketMessageProvider.ticketEntity != null) {
      delay(300).then((value) {
        ticketMessageProvider.scrollToBottom();
      });
    }
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title:ticketMessageProvider.ticketEntity !=null ?
          Text(LanguageProvider.translate("global","${ticketMessageProvider.ticketEntity?.title}")) :null,
        ),
        body: SizedBox(
          width: 1.sw,
          height: 1.sh,
          child: Builder(
            builder: (context) {
              if (ticketMessageProvider.ticketEntity == null) {
                // return LoadingAnimationWidget(gif: AppLotties.noChat, width: 100.w, height: 50.h,topPadding: 0,);
                return LoadingAnimationWidget(
                  gif: AppLottie.loading,
                  width: .4.sw,
                  height: .1.sh,
                  topPadding: 0.sh,
                );
              } else {
                return Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          // const TicketMessageTitleWidget(),
                          SizedBox(height: .01.sh),
                          const TicketMessagesWidget(),
                        ],
                      ),
                    ),
                    const TicketSendMessageWidget(),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
