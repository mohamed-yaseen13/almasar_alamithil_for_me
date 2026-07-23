import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/Theme/app_theme.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/helper_function/convert.dart';
import '../../../../core/widgets/empty_animation_widget.dart';
import '../provider/message_provider.dart';
import 'date_chat_widget.dart';
import 'message_widget.dart';

class MessagesWidget extends StatelessWidget {
  const MessagesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    MessageProvider messageProvider = Provider.of(context);
    return Expanded(
      child: Builder(
        builder: (context) {
          if (messageProvider.chatEntity!.messages.isEmpty) {
            // return const Center(child: Text("no_messages"));
            return const EmptyAnimationWidget(
              gif: AppLottie.empty,
              title: 'no_data',
            );
          }
          return ListView(
            reverse: true,
            controller: messageProvider.controllerList,
            children: List.generate(
              messageProvider.chatEntity?.messages.length ?? 3,
              (i) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 0.02.sw),
                  child: Column(
                    children: [
                      // if ((i == messageProvider.chatEntity!.messages.length - 1))
                      // DateChatWidget(
                      //   messageEntity: messageProvider.chatEntity!.messages[i],
                      // ),
                      MessageWidget(
                        messageEntity: messageProvider.chatEntity!.messages[i],
                      ),
                      SizedBox(height: .005.sh),
                      Row(
                        mainAxisAlignment:
                            messageProvider.chatEntity!.messages[i].fromMe()
                            ? MainAxisAlignment.start
                            : MainAxisAlignment.end,
                        children: [
                          Text(
                            formatTimeToAm(
                              messageProvider.chatEntity!.messages[i].date,
                            ),
                            style: context.text.bodyLarge,
                          ),
                          // Text(
                          //   getDiffTime(
                          //     messageProvider.chatEntity!.messages[i].date,
                          //   ),
                          //   style: AppStyles.style15Normal,
                          // ),
                        ],
                      ),
                      SizedBox(height: .005.sh),
                      if (((i != 0 &&
                          ((messageProvider.chatEntity!.messages[i].date
                                  .toLocal()
                                  .toString()
                                  .split(' ')
                                  .first)) !=
                              (messageProvider.chatEntity!.messages[i - 1].date
                                  .toLocal()
                                  .toString()
                                  .split(' ')
                                  .first))))
                        DateChatWidget(
                          messageEntity:
                              messageProvider.chatEntity!.messages[i - 1],
                        ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
