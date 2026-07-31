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

import '../../../../core/dialog/bottom_sheet_dialog.dart';
import '../../../../injection_container.dart';
import '../../../payment/presentation/providers/apple_pay.dart';
import '../../../payment/presentation/providers/payment_method_provider.dart';
import '../../../payment/presentation/widgets/create_order_payment_methods_list_widget.dart';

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

  void chargeWallet({required String value}) async{
    var check = await bottomSheetDialog(CreateOrderPaymentMethodsListWidget(isWallet: true,));
    final paymentMethodProvider = Constants.globalContext()
        .read<PaymentMethodProvider>();
    if (paymentMethodProvider.selectedEntity == null||check!=true) {
      return;
    }

    if(['apple'].contains(paymentMethodProvider.selectedEntity!.key)){
      bool check = await ApplePay(sl()).onApplePayPressed(convertDataToNum(value),'wallet',);
      if(check){
        successCharge(value: value);
      }else{
        showToast(LanguageProvider.translate('error', 'error'));
      }
    }else{
      navP(
        PaymentOnlinePage(url: 'payment_tap/$value/wallet?payment_type=${paymentMethodProvider.selectedEntity!.key}'),
        then: (val) async {
          if (val == 'paid') {
            SoundService.play(AppAudios.paymentSuccess);
            successCharge(value: value);
          } else if (val == 'filed') {
            showToast(LanguageProvider.translate('error', 'error'));
          }
        },
      );
    }

  }
  void successCharge({required String value}){
    navPop();
    successDialog(
      msg: "success_transaction",
      then: () {
        refresh();
      },
    );
    final provider = Constants.globalContext().read<ProfileProvider>();
    provider.userEntity!.wallet =
        provider.userEntity!.wallet + convertDataToNum(value);
    provider.rebuild();
    rebuild();
  }
}
