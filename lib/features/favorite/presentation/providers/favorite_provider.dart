import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/favorite/domain/usecases/favorite_use_cases.dart';
import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  Set favoriteIds = {};
  final FavoriteUseCases usecase;

  FavoriteProvider(this.usecase);

  List<CarEntity>? data = [];

  Map? inputs;
  bool isError = false;

  void clear() {
    data = null;
    inputs = null;
    pageIndex = 1;
    paginationFinished = false;
    paginationStarted = false;
    notifyListeners();
  }

  int pageIndex = 1;

  bool paginationFinished = false;

  bool paginationStarted = false;

  ScrollController controller = ScrollController();

  Future getData() async {
    isError = false;
    notifyListeners();

    final Map<String, dynamic> params = {'page': pageIndex};

    params.addAll(Map<String, dynamic>.from(inputs ?? {}));

    final response = await usecase.getFavoriteCars(params);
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

  void toggleFavorite(CarEntity car) async {
    if (!ProfileProvider.isLogin) {
      await bottomSheetDialog(GuestDialog());
      return;
    }
    usecase.updateFavorite({'id': car.id});
    if (favoriteIds.contains(car.id)) {
      favoriteIds.remove(car.id);
    } else {
      favoriteIds.add(car.id);
    }
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    this.inputs = inputs;
    refresh();
  }

  Future refresh() async {
    clear();
    await getData();
  }

  void pagination() {
    controller.addListener(() async {
      if (controller.position.atEdge && controller.position.pixels > 50) {
        if (!paginationFinished &&
            !paginationStarted &&
            (data?.isNotEmpty ?? false)) {
          paginationStarted = true;
          notifyListeners();
          await getData();
        }
      }
    });
  }
}
