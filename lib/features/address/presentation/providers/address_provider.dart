import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/pages/add_address_page.dart';
import 'package:almasar_alamithil/features/address/presentation/pages/address_page.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_operations.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class AddressProvider extends ChangeNotifier {
  List<AddressEntity> list = [
    AddressEntity(
      id: 0,
      title: 'home',
      subTitle: 'address',
      icon: AppImages.homeIcon,
    ),
    AddressEntity(
      id: 1,
      title: 'work',
      subTitle: 'address',
      icon: AppImages.workIcon,
    ),
    AddressEntity(
      id: 2,
      title: 'club',
      subTitle: 'address',
      icon: AppImages.clubIcon,
    ),
  ];

  LatLng? lat;
  LatLng? lng;

  List<TextFieldModel> addressInputs1 = [];
  List<TextFieldModel> addressInputs2 = [];
  List<TextFieldModel> addressInputs3 = [];

  final formKey = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();

  void rebuild() {
    notifyListeners();
  }

  void goToAddAddressPage() {
    reset();
    initAddressInputs();
    navP(AddAddressPage());
  }

  void goTo() {
    Constants.globalContext().read<AddressSelectorProvider>().selectedEntity =
        null;
    navP(AddressPage());
  }
}
