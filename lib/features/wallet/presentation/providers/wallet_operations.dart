import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_audios.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/dialog/success_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/audios.dart';
import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/payment_online_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/wallet/presentation/providers/wallet_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

extension WalletOperations on WalletProvider {
  void initWalletInputs() {
    walletInputs = [
      TextFieldModel(
        key: 'balance',
        controller: TextEditingController(),
        validator: (value) => validateBalance(value),
        title: Text(
          LanguageProvider.translate('wallet', 'add_balance2'),
          style: Constants.globalContext().text.bodyMedium,
        ),
        textInputType: TextInputType.numberWithOptions(),

        next: false,
        onChange: (val) {
          if (val.isNotEmpty) {
            if (num.tryParse(val) == null) {
              walletInputs.first.controller.clear();
              showToast(
                LanguageProvider.translate('validation', 'number_error'),
              );
            }
          }
        },
      ),
    ];
  }

  void submit() {
    String nameError = '';
    for (var element in walletInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }
    if (nameError.isEmpty) {
      chargeWallet(
        value: walletInputs
            .firstWhere((e) => e.key == 'balance')
            .controller
            .text,
      );
    } else {
      showToast(nameError.trim());
    }
  }

  void reset() {
    walletInputs = [];
    rebuild();
  }

  void chargeWallet({required String value}) {
    final provider = Constants.globalContext().read<ProfileProvider>();

    navP(
      PaymentOnlinePage(url: 'payment/$value/wallet'),
      then: (val) async {
        if (val == 'paid') {
          navPop();
          SoundService.play(AppAudios.paymentSuccess);
          successDialog(
            msg: "success_transaction",
            then: () {
              refresh();
            },
          );
          provider.userEntity!.wallet =
              provider.userEntity!.wallet + convertDataToNum(value);
          provider.rebuild();
          rebuild();
        } else if (val == 'filed') {
          showToast(LanguageProvider.translate('error', 'error'));
        }
      },
    );
  }
}
