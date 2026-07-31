import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_car_and_status_row_widget.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/all_orders_page/order_details_button_and_price_row_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final style = context.text.bodyMedium!.copyWith(
      fontSize: 16.sp,
      color: Color(0xFF3F4940),
    );
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: order.status.color,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: order.status.color.withAlpha(20),
            blurRadius: 12.r,
            spreadRadius: 0,
            offset: Offset(0.w, 4.h),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(start: 4.w),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OrderCarAndStatusRowWidget(order: order),
                SizedBox(height: 7.h),
                Row(
                  children: [
                    SvgWidget(svg: AppImages.orderDateIcon),
                    SizedBox(width: 8.w),
                    Text(
                      '${convertDateToStringDMMMY(order.startAt)}  ---  ${convertDateToStringDMMMY(order.endAt)}',
                      style: style,
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                if(order.location!=null)...[
                  Row(
                    children: [
                      SvgWidget(svg: AppImages.orderLocationIcon),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          order.location!,
                          style: style,
                          softWrap: true,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                ],
                OrderDetailsButtonAndPriceRowWidget(order: order),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
