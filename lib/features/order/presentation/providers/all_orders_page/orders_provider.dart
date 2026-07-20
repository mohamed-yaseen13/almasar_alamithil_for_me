import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_filter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersProvider extends ChangeNotifier {
  final OrderUseCases usecase;

  OrdersProvider(this.usecase) {
    pagination();
  }

  bool isError = false;

  List<OrderEntity>? data;

  Map<String, dynamic>? inputs;

  void clear() {
    isError = false;
    data = null;
    pageIndex = 1;
    paginationStarted = false;
    paginationFinished = false;
    notifyListeners();
  }

  Future<void> getData() async {
    isError = false;
    notifyListeners();

    final Map<String, dynamic> params = {'page': pageIndex};

    // params.addAll(Map<String, dynamic>.from(inputs ?? {}));

    List<String> status = [];
    if (Constants.globalContext()
            .read<AllOrdersFilterProvider>()
            .selectedEntity
            ?.id ==
        1) {
      status.addAll([
        'pending',
        'accepted',
        'way_to_user',
        'arrived',
        'in_progress',
      ]);
    } else {
      status.addAll(['completed', 'cancelled']);
    }
    params['status[]'] = status;

    final response = await usecase.getUserReservations(params);
    response.fold(
      (l) {
        isError = true;
        data = null;
      },
      (r) {
        data ??= [];
        pageIndex++;
        if (r.isEmpty) {
          paginationFinished = true;
        } else {
          data!.addAll(r);
        }
      },
    );
    paginationStarted = false;
    notifyListeners();
  }

  Future refresh() async {
    clear();
    await getData();
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    this.inputs = inputs;
    refresh();
  }

  ScrollController controller = ScrollController();

  int pageIndex = 1;

  bool paginationFinished = false;

  bool paginationStarted = false;

  void pagination() {
    controller.addListener(() async {
      if (controller.position.atEdge && controller.position.pixels > 50) {
        if (!paginationFinished &&
            !paginationStarted &&
            data != null &&
            data!.isNotEmpty) {
          paginationStarted = true;
          notifyListeners();
          await getData();
        }
      }
    });
  }

  void rebuild() {
    notifyListeners();
  }
}
