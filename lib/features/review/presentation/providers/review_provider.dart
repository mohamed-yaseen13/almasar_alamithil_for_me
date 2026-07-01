import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_details_page/order_details_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/pages/review_page.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:flutter/material.dart';

class ReviewProvider extends ChangeNotifier {
  int overAllRate = 0;
  int cleanRate = 0;
  int dateRate = 0;
  int qualityRate = 0;

  void rebuild() {
    notifyListeners();
  }

  List<TextFieldModel> reviewInputs = [];

  void goTo(OrderDetailsEntity order) {
    reset();
    initReviewInputs();
    navP(ReviewPage(order: order));
  }
}
