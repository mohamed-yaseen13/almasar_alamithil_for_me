
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/loading.dart';
import '../../../settings/domain/entities/settings_entity.dart';
import '../../../settings/presentation/providers/settings_provider.dart';

class ApplePay {
  Future<bool> onApplePayPressed(num total,{int? orderId}) async {
    SettingsProvider settingsProvider = Provider.of(Constants.globalContext(),listen: false);
    SettingsEntity settingsEntity = settingsProvider.data!;
    final paymentItems = [
      PaymentItem(
        label: 'Reservation',
        amount: total.toString(),
        status: PaymentItemStatus.final_price,
      )
    ];
    String id = (settingsEntity.applePayId ?? "merchant.almsar.apple.pay").trim();

    String defaultApplePay = '''{
  "provider": "apple_pay",
  "data": {
    "merchantIdentifier": "$id",
    "displayName": "المسار الامثل",
    "merchantCapabilities": ["3DS", "debit", "credit"],
    "supportedNetworks": ["amex", "visa", "discover", "masterCard"],
    "countryCode": "SA",
    "currencyCode": "SAR",
    "requiredBillingContactFields": ["name", "phoneNumber"],
    "requiredShippingContactFields": []
  }
}''';

    final m = {
      PayProvider.apple_pay:PaymentConfiguration.fromJsonString(
          defaultApplePay),
    };

    try {
      final result = await Pay(m).showPaymentSelector(PayProvider.apple_pay, paymentItems);


      Map<String ,dynamic> data = {};
      loading();
      data['transaction_identifier'] = result['transactionIdentifier'];
      data['payment_data'] = result['token'];
      data['payment_method'] = result['paymentMethod'];
      data['billingContact'] = result['billingContact'];
      data['price'] = total;
      if(orderId!=null){
        data['order_id'] = orderId;
      }
      var response = await BookUseCases(sl()).payApple(data);
      navPopLoading();
      return response.fold((l) {
        showToast(l.message!);
        return false;
      }, (r) {
        return true;
      });

      // onPaymentResult(result);
    } catch (e) {
      print(e);
      return false;
    }
  }
}