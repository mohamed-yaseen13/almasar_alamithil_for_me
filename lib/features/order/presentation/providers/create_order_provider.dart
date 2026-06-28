import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:flutter/material.dart';

class CreateOrderProvider extends ChangeNotifier {
  DateTime? deliveryDate;
  String? rentPeriod;
  String? deliveryTime;

  List<TextFieldModel> orderInputs = [];

  bool isAcceptTerms = false;

  void rebuild() {
    notifyListeners();
  }
}
