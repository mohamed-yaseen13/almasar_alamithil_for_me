import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderCarAndStatusRowWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderCarAndStatusRowWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: order.car.image!.image,
            width: 60.w,
            height: 60.w,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              order.car.name,
              style: context.text.bodyMedium!.copyWith(fontSize: 16.sp),
            ),
            Text(
              order.car.year,
              style: context.text.bodyMedium!.copyWith(
                fontSize: 16.sp,
                color: Color(0xFF3F4940),
              ),
            ),
          ],
        ),
        Spacer(),
        Container(
          height: 27.h,
          decoration: BoxDecoration(
            color: order.status.color.withAlpha(25),
            borderRadius: BorderRadius.circular(9999.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  LanguageProvider.translate('order', order.status.text),
                  style: context.text.headlineLarge!.copyWith(
                    fontSize: 11.sp,
                    color: order.status.color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
