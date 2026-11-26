import 'package:flutter/material.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/usecases/banner_use_cases.dart';

class BannersProvider extends ChangeNotifier {
  List<BannerEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final BannerUseCases useCase;
  BannersProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getBanners();
    result.fold(
      (l) {
        isError = true;
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {}

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
}
