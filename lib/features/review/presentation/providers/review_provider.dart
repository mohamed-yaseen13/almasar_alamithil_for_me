import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/review/domain/entities/review_tab_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/pages/review_page.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_operations.dart';
import 'package:flutter/material.dart';

class ReviewProvider extends ChangeNotifier {
  double overAllRate = 0;
  double cleanRate = 0;
  double dateRate = 0;
  double qualityRate = 0;

  List<ReviewTabEntity> tabs = [
    ReviewTabEntity(id: 0, name: 'perfect'),
    ReviewTabEntity(id: 1, name: 'clean'),
    ReviewTabEntity(id: 2, name: 'fast'),
  ];

  OrderEntity? order;

  OrderUseCases useCase;
  ReviewProvider(this.useCase);

  void rebuild() {
    notifyListeners();
  }

  List<TextFieldModel> reviewInputs = [];

  void goTo(OrderEntity order) {
    this.order = order;
    reset();
    initReviewInputs();
    navP(ReviewPage(order: order));
  }
}
