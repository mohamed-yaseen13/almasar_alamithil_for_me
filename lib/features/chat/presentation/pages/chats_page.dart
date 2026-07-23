import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/widgets/empty_animation_widget.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../../../language/presentation/provider/language_provider.dart';
import '../provider/chats_provider.dart';
import '../widgets/chats_widget.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});
  @override
  Widget build(BuildContext context) {
    ChatsProvider chatsProvider = Provider.of(context);
    chatsProvider.pagination();
    return RefreshIndicator(
      onRefresh: () async {
        chatsProvider.refresh();
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(LanguageProvider.translate("chat", "chat")),
        ),
        body: SizedBox(
          width: 1.sw,
          height: 1.sh,
          child: SingleChildScrollView(
            controller: chatsProvider.controller,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                if (chatsProvider.chats?.isEmpty ?? false)
                  const EmptyAnimationWidget(
                    gif: AppLottie.empty,
                    title: 'no_data',
                  ),
                ...List.generate(chatsProvider.chats?.length ?? 1, (index) {
                  if (chatsProvider.chats == null) {
                    return Center(
                      child: LoadingAnimationWidget(
                        gif: AppLottie.loading,
                        width: .90.sw,
                        height: .40.sh,
                        topPadding: 0,
                      ),
                    );
                  }
                  return ChatsWidget(chatEntity: chatsProvider.chats![index]);
                }),
                SizedBox(height: .12.sh),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
