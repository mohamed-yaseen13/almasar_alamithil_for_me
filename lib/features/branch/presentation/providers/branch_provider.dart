import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/domain/usecases/branch_use_cases.dart';
import 'package:almasar_alamithil/features/branch/presentation/pages/branches_page.dart';
import 'package:flutter/material.dart';

class BranchProvider extends ChangeNotifier {
  List<BranchEntity>? data;

  Map<dynamic, dynamic>? inputs;

  bool isError = false;

  final BranchUseCases useCase;
  BranchProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getBranches();
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    navP(BranchesPage());
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }
}
