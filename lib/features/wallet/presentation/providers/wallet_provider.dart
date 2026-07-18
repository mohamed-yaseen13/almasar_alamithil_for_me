import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/wallet/domain/entities/wallet_entity.dart';
import 'package:almasar_alamithil/features/wallet/presentation/pages/wallet_page.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_operations.dart';
import 'package:flutter/material.dart';

class WalletProvider extends ChangeNotifier {
  WalletEntity wallet = WalletEntity(
    balance: 1250,
    transactions: [
      Transaction(
        icon: AppImages.walletCarIcon,
        name: 'حجز سيارة #1234',
        date: '12 يونيو 2024',
        price: 1200,
        isAdding: false,
      ),
      Transaction(
        icon: AppImages.walletWalletIcon,
        name: 'إضافة رصيد',
        date: '10 يونيو 2024',
        price: 500,
        isAdding: true,
      ),
      Transaction(
        icon: AppImages.walletTimeIcon,
        name: 'تمديد حجز #1234',
        date: '11 يونيو 2024',
        price: 120,
        isAdding: false,
      ),
    ],
  );

  List<TextFieldModel> walletInputs = [];
  final formKey = GlobalKey<FormState>();

  void rebuild() {
    notifyListeners();
  }

  void goTo() {
    if (!ProfileProvider.isLogin) {
      showGuestDialog();
      return;
    }
    reset();
    initWalletInputs();
    navP(WalletPage());
  }
}
