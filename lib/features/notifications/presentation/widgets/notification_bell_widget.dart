import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/notifications/presentation/provider/notification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class NotificationBellWidget extends StatelessWidget {
  const NotificationBellWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<NotificationProvider>().goToNotificationPage();
      },
      child: Stack(
        children: [
          SvgWidget(svg: AppImages.notificationIcon, width: 28.w, height: 28.h),
          // Positioned(
          //   child: Container(
          //     width: 40.w,
          //     height: 14.w,
          //     decoration: BoxDecoration(
          //       color: Colors.red,
          //       shape: BoxShape.circle,
          //     ),
          //     child: Center(
          //       child: Text(
          //         '4',
          //         style: context.text.bodyMedium!.copyWith(
          //           fontSize: 9.sp,
          //           color: Colors.white,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}
