import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';

class CreateOrderProvider extends ChangeNotifier {
  DateTime? deliveryDate;
  String? deliveryTime;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> orderInputs = [];
  bool isAcceptTerms = false;

  late CarEntity car;

  void rebuild() {
    notifyListeners();
  }
}
