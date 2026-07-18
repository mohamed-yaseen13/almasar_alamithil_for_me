import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/wallet/domain/entities/operation_entity.dart';
import 'package:almasar_alamithil/features/wallet/domain/usecases/wallet_use_cases.dart';
import 'package:almasar_alamithil/features/wallet/presentation/pages/wallet_page.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_operations.dart';
import 'package:almasar_alamithil/features/wallet/presentation/widgets/add_balance_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';

class WalletProvider extends ChangeNotifier {
  final WalletUseCases usecase;

  WalletProvider(this.usecase) {
    pagination();
  }

  bool isError = false;

  List<OperationEntity>? data;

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

    params.addAll(Map<String, dynamic>.from(inputs ?? {}));

    final response = await usecase.getWalletOperations(params);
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
    if (!ProfileProvider.isLogin) {
      showGuestDialog();
      return;
    }
    this.inputs = inputs;
    refresh();
    initWalletInputs();
    navP(WalletPage());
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

  List<TextFieldModel> walletInputs = [];
  final formKey = GlobalKey<FormState>();

  void rebuild() {
    notifyListeners();
  }

  void showAddBalanceBottomSheet() async {
    reset();
    initWalletInputs();
    await bottomSheetDialog(AddBalanceBottomSheetWidget());
  }
}
