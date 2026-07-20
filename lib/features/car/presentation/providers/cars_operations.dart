import 'dart:async';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension CarOperations on CarsProvider {
  void initSearch() async {
    search = [
      TextFieldModel(
        key: 'search',
        controller: TextEditingController(),
        hint: LanguageProvider.translate('home', 'search'),
        next: false,
        validator: (value) {
          return null;
        },
        prefix: SvgWidget(svg: AppImages.searchIcon),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
        onChange: onTextChanged,
      ),
    ];
  }

  void onTextChanged(String? value) {
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 1500), () {
      refresh();
      timer?.cancel();
    });
  }
}
