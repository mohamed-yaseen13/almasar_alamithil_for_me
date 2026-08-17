
import 'dart:convert';

import 'package:almasar_alamithil/features/order/domain/usecases/order_use_cases.dart';
import 'package:flutter/cupertino.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/dialog/snack_bar.dart';
import '../../../../core/helper_function/loading.dart';
import '../../../settings/domain/entities/settings_entity.dart';
import '../../../settings/presentation/providers/settings_provider.dart';

class ApplePay {
  OrderUseCases useCases;
  ApplePay(this.useCases);
   Future<bool> onApplePayPressed(num total,String type,{int? reservationId}) async {
    SettingsProvider settingsProvider = Provider.of(Constants.globalContext(),listen: false);
    SettingsEntity settingsEntity = settingsProvider.data!;
    final paymentItems = [
      PaymentItem(
        label: 'Reservation',
        amount: total.toString(),
        status: PaymentItemStatus.final_price,
      )
    ];

    String id = (settingsEntity.applePayId ?? "merchant.almsar.apple.paay").trim();
    String defaultApplePay = '''
{
  "provider": "apple_pay",
  "data": {
    "merchantIdentifier": "$id",
    "displayName": "المسار الامثل",
    "merchantCapabilities": [
      "3DS",
      "debit",
      "credit"
    ],
    "supportedNetworks": [
      "mada",
      "visa",
      "masterCard",
      "amex"
    ],
    "countryCode": "SA",
    "currencyCode": "SAR",
    "requiredBillingContactFields": [
      "name",
      "phoneNumber"
    ],
    "requiredShippingContactFields": []
  }
}
''';


    final m = {
      PayProvider.apple_pay:PaymentConfiguration.fromJsonString(
          defaultApplePay),
    };

    try {
      final result = await Pay(m).showPaymentSelector(PayProvider.apple_pay, paymentItems);



      loading();

      final token = jsonDecode(result['token']);

      final body = {
        "transaction_identifier": result["transactionIdentifier"],
        "payment_method": result["paymentMethod"],
        "billing_contact": result["billingContact"],
        "token_data": token,
        "price": total,
        'type': type,
      };
      if(reservationId!=null){
        body['reservation_id'] = reservationId;
      }
      var response = await useCases.applePay(body);
      navPopLoading();
      // const encoder = JsonEncoder.withIndent('  ');
      // debugPrint(encoder.convert(result));
      // return false;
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