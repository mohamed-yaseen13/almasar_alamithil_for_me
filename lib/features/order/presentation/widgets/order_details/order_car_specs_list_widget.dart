import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/widgets/order_details/order_car_spec_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderCarSpecsListWidget extends StatelessWidget {
  final OrderEntity order;

  const OrderCarSpecsListWidget({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final specs = order.features;
    return Wrap(
      runSpacing: 5.h,
      spacing: 5.w,
      children: List.generate(specs.length, (index) {
        return OrderCarSpecWidget(spec: specs[index]);
      }),
    );
  }
}
