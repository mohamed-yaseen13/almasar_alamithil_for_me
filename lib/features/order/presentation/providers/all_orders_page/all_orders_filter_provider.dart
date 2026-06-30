import 'package:almasar_alamithil/features/order/domain/entities/all_orders_page/order_filter_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/all_orders_page/all_orders_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/constants/constants.dart';

class AllOrdersFilterProvider extends ChangeNotifier {
  List<OrderFilterEntity> filters = [
    OrderFilterEntity(id: 1, name: 'now'),
    OrderFilterEntity(id: 2, name: 'past'),
  ];

  OrderFilterEntity? selectedEntity;

  bool isSelected(OrderFilterEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(OrderFilterEntity entity) async {
    selectedEntity = entity;

    Constants.globalContext().read<AllOrdersProvider>().isNow =
        selectedEntity!.id == 1;
    Constants.globalContext().read<AllOrdersProvider>().rebuild();

    notifyListeners();
  }

  void initFilter() {
    selectedEntity =
        filters[Constants.globalContext().read<AllOrdersProvider>().isNow
            ? 0
            : 1];
  }
}
