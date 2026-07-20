import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_status.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/timeline_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class OrderStatusListWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderStatusListWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderStatusProvider = context.watch<OrderStatusProvider>();
    if(order.status==OrderStatus.cancelled){
      return SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LanguageProvider.translate('order', 'order_status'),
          style: context.text.titleMedium,
        ),
        SizedBox(height: 12.h),
        Builder(
          builder: (context) {

            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Color(0xFFE2E2E5), width: 1.w),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),
                    ...List.generate(orderStatusProvider.steps.length, (index) {
                      final step = orderStatusProvider.steps[index];
                      return TimelineTileWidget(
                        step: step,
                        index: index,
                        order: order,
                        color: order.status==OrderStatus.cancelled?Colors.red.shade800:null,
                      );
                    }),
                  ],
                ),
              ),
            );
          }
        ),
      ],
    );
  }
}
