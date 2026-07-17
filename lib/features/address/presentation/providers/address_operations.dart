import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

extension AddressOperations on AddressProvider {
  void initAddressInputs() {
    addressInputs1 = [
      TextFieldModel(
        key: 'city_name',
        controller: TextEditingController(),
        validator: (value) => validateAddressName(value),
        title: Text(
          LanguageProvider.translate('address', 'city'),
          style: Constants.globalContext().text.bodyMedium,
        ),
      ),
      TextFieldModel(
        key: 'street_name',
        controller: TextEditingController(),
        validator: (value) => validateStreetName(value),
        title: Text(
          LanguageProvider.translate('address', 'street_name'),
          style: Constants.globalContext().text.bodyMedium,
        ),
      ),
      TextFieldModel(
        key: 'building_number',
        controller: TextEditingController(),
        validator: (value) => validateBuilding(value),
        title: Text(
          LanguageProvider.translate('address', 'building_number'),
          style: Constants.globalContext().text.bodyMedium,
        ),
        width: 0.28.sw,
        textInputType: TextInputType.number,
      ),
      TextFieldModel(
        key: 'floor_number',
        controller: TextEditingController(),
        validator: (value) => validateFloor(value),
        title: Text(
          LanguageProvider.translate('address', 'floor_number'),
          style: Constants.globalContext().text.bodyMedium,
        ),
        width: 0.28.sw,
        textInputType: TextInputType.number,
      ),
      TextFieldModel(
        key: 'apartment_number',
        controller: TextEditingController(),
        validator: (value) => validateApartment(value),
        title: Text(
          LanguageProvider.translate('address', 'apartment_number'),
          style: Constants.globalContext().text.bodyMedium,
        ),
        width: 0.28.sw,
        textInputType: TextInputType.number,
      ),
    ];
    addressInputs2 = [
      TextFieldModel(
        key: 'address_name',
        controller: TextEditingController(),
        validator: (value) => null,
        title: Text(
          LanguageProvider.translate('address', 'favorite_address_name'),
          style: Constants.globalContext().text.bodyMedium,
        ),
      ),
    ];
    addressInputs3 = [
      TextFieldModel(
        key: 'address_type',
        controller: TextEditingController(),
        validator: (value) => validateAddressType(value),
        title: Text(
          LanguageProvider.translate('address', 'address_type'),
          style: Constants.globalContext().text.bodyMedium,
        ),
      ),
    ];
    Constants.globalContext().read<AddressTypeProvider>().initAddressType();
  }

  void reset() {
    addressInputs1 = [];
    addressInputs2 = [];
    addressInputs3 = [];
    rebuild();
  }

  void submit() {
    String nameError = '';
    for (var element in addressInputs1) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }
    for (var element in addressInputs2) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }

    if (nameError.isEmpty) {
      navPop(); // create address
    } else {
      showToast(nameError.trim());
    }
  }

  void addAddressType() {
    String nameError = '';
    for (var element in addressInputs3) {
      if (!formKey2.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }
    if (nameError.isEmpty) {
      navPop();
    } else {
      showToast(nameError.trim());
    }
  }
}
