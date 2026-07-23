
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/helper_function/helper_function.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/message_provider.dart';
import '../widgets/messages_widget.dart';
import '../widgets/send_message_widget.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    MessageProvider messageProvider = Provider.of(context);
    if (messageProvider.chatEntity != null) {
      delay(300).then((value) {
        messageProvider.scrollToBottom();
      });
    }
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(LanguageProvider.translate('chat', 'chat')),),
        body: SafeArea(
          child: SizedBox(
            width: 1.sw,
            height: 1.sh,
            child: Builder(
              builder: (context) {
                if (messageProvider.chatEntity == null) {
                  return LoadingAnimationWidget(
                    gif: AppLottie.loading,
                    width: .100.sw,
                    height: .50.sh,
                    topPadding: 0,
                  );
                }
                return Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          // const MessageTitleWidget(),
                          const MessagesWidget(),
                        ],
                      ),
                    ),
                    const SendMessageWidget(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
