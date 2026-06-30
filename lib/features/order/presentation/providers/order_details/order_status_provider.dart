import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/step_entity.dart';
import 'package:flutter/material.dart';

class OrderStatusProvider extends ChangeNotifier {
  List<StepEntity> steps = [
    StepEntity(
      title: "requested",
      subtitle: "wait_approval",
      date: "10_march",
      id: 1,
    ),

    StepEntity(
      title: "accepted",
      subtitle: "car_is_ready",
      date: "11_march",
      id: 2,
    ),

    StepEntity(
      title: "on_going_2",
      subtitle: "the_car_with_you",
      date: "12_march",
      id: 3,
    ),

    StepEntity(title: "finished", subtitle: "wait_return", date: "", id: 4),
  ];

  int activeStep = 1;

  void nextStep() {
    if (activeStep < steps.length) {
      activeStep++;
    }
    notifyListeners();
  }
}
