import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:flutter/material.dart';

class CouponProvider extends ChangeNotifier {
  bool couponIsApplied = false;
  double savedMoney = 0;

  List<TextFieldModel> inputs = [];

  void rebuild() {
    notifyListeners();
  }
}
