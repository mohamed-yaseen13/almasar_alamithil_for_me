import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_summary_page.dart';
import 'package:flutter/material.dart';

class OrderSummaryProvider extends ChangeNotifier {
  void goTo() {
    navP(OrderSummaryPage());
  }
}
