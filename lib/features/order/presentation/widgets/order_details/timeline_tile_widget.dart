import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_status_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_status_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:timeline_tile/timeline_tile.dart';

class TimelineTileWidget extends StatelessWidget {
  final StepEntity step;
  final int index;
  final OrderEntity order;
  final Color? color;

  const TimelineTileWidget({
    super.key,
    this.color,
    required this.step,
    required this.index,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final orderStatusProvider = context.read<OrderStatusProvider>();

    return TimelineTile(
      isFirst: index == 0,
      isLast: index == orderStatusProvider.steps.length - 1,
      beforeLineStyle: LineStyle(
        color: step.id <= order.status.index + 1
            ? color??context.colors.primary
            : Color(0xffD9D9D9),
        thickness: 2.w,
      ),
      afterLineStyle: LineStyle(
        color: index < order.status.index + 1
            ? color??context.colors.primary
            : Color(0xffD9D9D9),
        thickness: 2.w,
      ),
      indicatorStyle: IndicatorStyle(
        width: 24.w,
        height: 24.w,
        indicator: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: step.id <= order.status.index + 1
                ? color??context.colors.primary
                : Color(0xffE8E8E8),
          ),
          child: step.id <= order.status.index + 1
              ? Icon(Icons.check, color: Colors.white, size: 14.sp)
              : Center(
                  child: Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: Color(0xff9E9E9E),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
        ),
      ),
      endChild: OrderStatusWidget(step: step, order: order),
    );
  }
}
