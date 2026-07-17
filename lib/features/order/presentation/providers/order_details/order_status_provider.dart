import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:flutter/material.dart';

class OrderStatusProvider extends ChangeNotifier {
  List<StepEntity> steps = [
    StepEntity(title: "pending", subtitle: "wait_approval", id: 1),

    StepEntity(title: "accepted", subtitle: "car_is_ready", id: 2),

    StepEntity(title: "way_to_user", subtitle: "car_is_ready", id: 3),

    StepEntity(title: "arrived", subtitle: "car_is_ready", id: 4),

    StepEntity(title: "in_progress", subtitle: "the_car_with_you", id: 5),

    StepEntity(title: "completed", subtitle: "wait_return", id: 6),
  ];
}
