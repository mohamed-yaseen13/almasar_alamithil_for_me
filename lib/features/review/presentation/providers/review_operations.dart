import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/helper_function.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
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
        validator: (value) {
          return null;
        },
        hint: "share_your_opinion",
        min: 5,
        max: 10,
      ),
    ];
  }

  void sumbit() async {
    loading();
    await delay(300);
    navPopLoading();
    Constants.globalContext().read<NavBarProvider>().goTo();
  }

  void reset() {
    overAllRate = 0;
    cleanRate = 0;
    dateRate = 0;
    qualityRate = 0;
    reviewInputs = [];
  }
}
