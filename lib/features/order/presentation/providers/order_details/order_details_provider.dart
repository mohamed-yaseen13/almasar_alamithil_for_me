import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/order/presentation/pages/order_details_page.dart';
import 'package:flutter/material.dart';

class OrderDetailsProvider extends ChangeNotifier {
  OrderEntity? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final OrderUseCases useCase;
  OrderDetailsProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getUserReservationDetails(inputs!);
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data = r;
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) async {
    this.inputs = inputs;
    await refresh();
    navP(OrderDetailsPage(order: data!));
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  int rate = 0;

  void rebuild() {
    notifyListeners();
  }
}
