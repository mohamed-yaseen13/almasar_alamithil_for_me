import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/review/domain/entities/review_tab_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

extension ReviewOperations on ReviewProvider {
  void setOverAllRate(int rate) {
    overAllRate = rate;
    rebuild();
  }

  void setCleanRate(int rate) {
    cleanRate = rate;
    rebuild();
  }

  void setDateRate(int rate) {
    dateRate = rate;
    rebuild();
  }

  void setQualityRate(int rate) {
    qualityRate = rate;
    rebuild();
  }

  void initReviewInputs() {
    reviewInputs = [
      TextFieldModel(
        key: 'review',
        controller: TextEditingController(),
        validator: (_) => null,
        hint: "share_your_opinion",
        min: 5,
        max: 10,
      ),
    ];
  }

  void sumbit() async {
    loading();
    Map<String, dynamic> data = {};
    data['reservation_id'] = order!.id;
    data['rate'] = overAllRate;
    data['clean_rate'] = cleanRate;
    data['time_rate'] = dateRate;
    data['qaulity_rate'] = qualityRate;
    data['comment'] = reviewInputs
        .firstWhere((e) => e.key == 'review')
        .controller
        .text;
    for (var i in tabs) {
      data[i.name] = i.isSelected;
    }
    final result = await useCase.rateReservation(data);
    navPopLoading();

    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        Constants.globalContext().read<OrderDetailsProvider>().rate = 5;
        Constants.globalContext().read<OrderDetailsProvider>().rebuild();
        navPop();
      },
    );
  }

  void reset() {
    overAllRate = 0;
    cleanRate = 0;
    dateRate = 0;
    qualityRate = 0;
    reviewInputs = [];
  }

  void toggleTab(ReviewTabEntity tab) {
    tab.isSelected = !tab.isSelected;
    rebuild();
  }
}
