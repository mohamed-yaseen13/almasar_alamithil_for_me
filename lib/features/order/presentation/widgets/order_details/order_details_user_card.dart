import 'package:almasar_alamithil/core/models/user_info_class.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/user_message_button.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/Theme/app_theme.dart';
import 'user_call_button.dart';

class OrderDetailsUserCard extends StatelessWidget {
  final UserInfoClass user;
  const OrderDetailsUserCard({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.colors.brightness == Brightness.light
            ? Colors.white
            : context.colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.colors.primary.withValues(alpha: 0.3),
          width: 1.5.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: CachedNetworkImageProvider(user.image!),
                radius: 20.w,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name??"",
                      style: context.text.bodyMedium?.copyWith(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: context.colors.onSurface,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      user.phone,
                      style: context.text.bodySmall?.copyWith(
                        fontSize: 12.sp,
                        color: context.colors.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          ...[
            SizedBox(height: 16.h),
            Row(
                children: [
                  Expanded(
                    child: UserMessageButton(
                      phone: user.phone,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: UserCallButton(
                      phone: user.phone,
                    ),
                  ),
                ]
            ),
          ],
        ],
      ),
    );
  }
}
