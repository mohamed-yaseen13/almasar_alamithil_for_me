import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/areas_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/cities_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';

extension AddressInputsOperations on AddressProvider {
  void initAddressInputs() {
    addressInputs1 = [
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
        validator: (_) => null,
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
        validator: (_) => null,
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
        validator: (_) => null,
        title: Text(
          LanguageProvider.translate('address', 'apartment_number'),
          style: Constants.globalContext().text.bodyMedium,
        ),
        width: 0.28.sw,
        textInputType: TextInputType.number,
      ),
    ];
  }

  void initInputs2() {
    addressInputs2 = [
      TextFieldModel(
        key: 'address_name',
        controller: TextEditingController(),
        validator: (value) => validateAddressName(value),
        title: Text(
          LanguageProvider.translate('address', 'favorite_address_name'),
          style: Constants.globalContext().text.bodyMedium,
        ),
      ),
    ];
  }

  void reset() {
    addressInputs1 = [];
    addressInputs2 = [];
    selectedLocation = null;
    Constants.globalContext().read<CitiesProvider>().reset();
    Constants.globalContext().read<AreasProvider>().reset();
    address = null;
    rebuild();
  }

  void resetInputs2() {
    addressInputs2 = [];
    rebuild();
  }

  void setAddress(AddressEntity address) {
    selectedLocation = LatLng(address.lat, address.lng);

    Constants.globalContext().read<CitiesProvider>().selectedCity =
        address.area!.city;
    Constants.globalContext().read<AreasProvider>().selectedArea = address.area;

    initAddressInputs();
    final values = {
      "street_name": address.streetName,
      "building_number": address.buildingNumber?.toString(),
      "floor_number": address.floorNumber?.toString(),
      "apartment_number": address.apartmentNumber?.toString(),
    };

    for (final entry in values.entries) {
      if (!entry.value.isNullOrEmpty()) {
        addressInputs1.firstWhere((e) => e.key == entry.key).controller.text =
            entry.value ?? '';
      }
    }

    if (address.addressName == 'home' ||
        address.addressName == 'work' ||
        address.addressName == 'club') {
      Constants.globalContext()
          .read<AddressTypeProvider>()
          .selectedEntity = Constants.globalContext()
          .read<AddressTypeProvider>()
          .list
          .firstWhere((e) => e.name == address.addressName);
    } else {
      initInputs2();
      addressInputs2
              .firstWhere((e) => e.key == 'address_name')
              .controller
              .text =
          address.addressName;
    }
  }
}
