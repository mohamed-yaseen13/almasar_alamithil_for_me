import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_status.dart';
import 'package:flutter/material.dart';

class OrderStatusProvider extends ChangeNotifier {
  List<StepEntity> steps = [
    StepEntity(title: "pending", subtitle: "wait_approval", id: 1,color: OrderStatus.pending.color),

    StepEntity(title: "accepted", subtitle: "car_is_ready", id: 2,color: OrderStatus.accepted.color),

    StepEntity(title: "way_to_user", subtitle: "way_to_user_description", id: 3,color: OrderStatus.wayToUser.color),

    StepEntity(title: "arrived", subtitle: "arrived_description", id: 4,color: OrderStatus.arrived.color),

    StepEntity(title: "in_progress", subtitle: "the_car_with_you", id: 5,color: OrderStatus.inProgress.color),

    StepEntity(title: "completed", subtitle: "wait_return", id: 6,color: OrderStatus.completed.color),
  ];
}
