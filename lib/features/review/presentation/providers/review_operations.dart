import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:almasar_alamithil/features/review/domain/entities/review_tab_entity.dart';
import 'package:almasar_alamithil/features/review/presentation/providers/review_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/models/app_review.dart';

extension ReviewOperations on ReviewProvider {
  void setOverAllRate(double rate) {
    overAllRate = rate;
    rebuild();
  }

  void setCleanRate(double rate) {
    cleanRate = rate;
    rebuild();
  }

  void setDateRate(double rate) {
    dateRate = rate;
    rebuild();
  }

  void setQualityRate(double rate) {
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
    Map<String, dynamic> data = {};
    data['reservation_id'] = order!.id;
    data['rate'] = overAllRate;
    data['clean_rate'] = cleanRate;
    data['time_rate'] = dateRate;
    data['quality_rate'] = qualityRate;
    data['comment'] = reviewInputs
        .firstWhere((e) => e.key == 'review')
        .controller
        .text;
    for (var i in tabs) {
      data[i.name] = i.isSelected;
    }
    loading();
    final result = await useCase.rateReservation(data);
    navPopLoading();

    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        if(overAllRate>=4){
          AppReviewService.instance.requestReview();
          // AppReviewService.instance.openStore();
        }
        Constants.globalContext().read<OrderDetailsProvider>().applyRate();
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
