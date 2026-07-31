import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/widgets/loading_animation_widget.dart';
import '../provider/notification_provider.dart';
import '../widgets/notification_item_widget.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    NotificationProvider notificationProvider = Provider.of(context);
    return Scaffold(
      appBar: AppBarWidget(title: 'notifications'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: .04.sh),
        child: RefreshIndicator(
          onRefresh: () async {
            notificationProvider.refresh();
          },
          child: SingleChildScrollView(
            controller: notificationProvider.controller,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Builder(
              builder: (context) {
                if (notificationProvider.notifications == null) {
                  return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
                  //  return const Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
                } else if (notificationProvider.notifications!.isEmpty) {
                  // return const EmptyAnimationWidget(
                  //   gif: 'assets/lottie/no_search.json',
                  //   title: 'no_notifications',
                  // );
                  return SizedBox();
                } else {
                  return Wrap(
                    runSpacing: 20.h,
                    children: List.generate(
                      notificationProvider.notifications!.length,
                      (index) {
                        return NotificationItemWidget(
                          notification:
                              notificationProvider.notifications![index],
                        );
                      },
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
