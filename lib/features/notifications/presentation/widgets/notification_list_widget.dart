// import 'package:gymcare/core/widgets/error_animation_widget.dart';
// import 'package:gymcare/core/widgets/loading_animation_widget.dart';
// import 'package:gymcare/features/notifications/domain/entities/notification_entity.dart';
// import 'package:gymcare/features/notifications/presentation/widgets/notification_item_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../../core/constants/app_lotties.dart';
// import '../../../../core/widgets/empty_animation_widget.dart';
// import '../../../../core/widgets/styled_divider_widget.dart';
//
// class NotificationListWidget extends StatelessWidget {
//   final List<NotificationEntity> notifications;
//   final bool isLoading;
//   final bool isError;
//   final Function(NotificationEntity)? onNotificationTap;
//   final VoidCallback onRefresh;
//
//   const NotificationListWidget({
//     super.key,
//     required this.notifications,
//     this.isLoading = false,
//     this.isError = false,
//     this.onRefresh = _defaultRefresh,
//     this.onNotificationTap,
//   });
//
//   static Future<void> _defaultRefresh() async {}
//
//   @override
//   Widget build(BuildContext context) {
//     // Error state
//     if (isError) {
//       return ErrorAnimationWidget(
//         gif: AppLottie.empty,
//         onRefresh: onRefresh,
//         title: 'try_again',
//       );
//     }
//
//     // Loading state
//     if (isLoading) {
//       return const LoadingAnimationWidget(gif: AppLottie.loading);
//     }
//
//     // Empty state
//     if (notifications.isEmpty) {
//       return const EmptyAnimationWidget(
//         gif: AppLottie.empty,
//         title: 'no_notifications',
//       );
//     }
//
//     // Data state
//     return RefreshIndicator(
//       onRefresh: () async {
//         onRefresh();
//       },
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView.separated(
//                 physics: const BouncingScrollPhysics(),
//                 padding: EdgeInsets.symmetric(vertical: 10.h),
//                 itemCount: notifications.length,
//                 separatorBuilder: (_, __) => Padding(
//                   padding: EdgeInsets.symmetric(vertical: 16.h),
//                   child: const StyledDividerWidget(),
//                 ),
//                 itemBuilder: (context, index) {
//                   return NotificationItemWidget(
//                     notification: notifications[index],
//                     onTap: onNotificationTap != null
//                         ? () => onNotificationTap!(notifications[index])
//                         : null,
//                   );
//                 },
//               ),
//             ),
//             SizedBox(height: 22.h),
//           ],
//         ),
//       ),
//     );
//   }
// }
