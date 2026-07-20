import 'dart:async';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/car/presentation/pages/search_page.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_operations.dart';
import 'package:flutter/material.dart';
import '../../../../core/models/text_field_model.dart';
import '../../domain/entities/car_entity.dart';
import '../../domain/usecases/car_use_cases.dart';

class CarsProvider extends ChangeNotifier {
  final CarUseCases usecase;

  CarsProvider(this.usecase) {
    pagination();
  }

  bool isError = false;

  List<CarEntity>? data;

  Map<String,dynamic>? inputs;
  Timer? timer;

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

    params.addAll(Map<String, dynamic>.from(inputs ?? {}));

    String searchText = search
        .firstWhere((e) => e.key == 'search')
        .controller
        .text;

    if (searchText.isNotEmpty) {
      params.addAll({'search': searchText});
    }

    final response = await usecase.getCars(params);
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
    initSearch();
    refresh();
    navP(SearchPage());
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

  List<TextFieldModel> search = [];
}
