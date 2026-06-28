import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_details_page.dart';
import 'package:flutter/material.dart';

class OrderDetailsProvider extends ChangeNotifier {
  void goTo() {
    navP(OrderDetailsPage());
  }
}
