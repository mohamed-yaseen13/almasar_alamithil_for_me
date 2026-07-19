import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/notifications/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationEntity notification;

  const NotificationItemWidget({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: context.colors.primary.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, color: context.colors.primary, size: 20.w),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8.h,
            children: [
              Row(
                spacing: 8.w,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.colors.onSurfaceVariant,
                    ),
                    width: 5.w,
                    height: 5.w,
                  ),
                  Expanded(
                    child: Text(
                      notification.title,
                      style: context.text.bodySmall!.copyWith(
                        color: context.colors.onSurface,
                      ),
                    ),
                  ),
                  SizedBox(width: 20.w),
                  _NotificationStyledText(
                    text: getDiffTime(notification.createdAt),
                  ),
                ],
              ),
              Text(
                notification.description,
                style: context.text.bodySmall!.copyWith(
                  color: context.colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _NotificationStyledText extends StatelessWidget {
  final String text;
  const _NotificationStyledText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: context.text.bodySmall!.copyWith(
        fontSize: 12.sp,
        fontWeight: FontWeight.w600,
        color: context.colors.onSurface,
      ),
    );
  }
}
