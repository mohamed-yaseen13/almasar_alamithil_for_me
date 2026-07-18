import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/domain/usecases/address_use_cases.dart';
import 'package:almasar_alamithil/features/address/presentation/pages/add_address_page.dart';
import 'package:almasar_alamithil/features/address/presentation/pages/address_page.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_inputs_operations.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../core/dialog/snack_bar.dart';

class AddressProvider extends ChangeNotifier {
  List<AddressEntity>? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final AddressUseCases useCase;
  AddressProvider(this.useCase);

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getAddresses();
    result.fold(
      (l) {
        isError = true;
        showToast(l.message!);
      },
      (r) {
        data ??= [];
        data!.addAll(r);
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) {
    if (!ProfileProvider.isLogin) {
      showGuestDialog();
      return;
    }
    Constants.globalContext().read<AddressSelectorProvider>().reset();
    navP(AddressPage());
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  // Future<bool> editAddress(Map<String, dynamic> inputs) async {
  //   bool success = false;
  //   final result = await useCase.editAddress(inputs);
  //   result.fold(
  //     (l) {
  //       showToast(l.message!);
  //     },
  //     (r) {
  //       final index = data?.indexWhere((e) => e.id == r.id) ?? -1;
  //       if (index != -1) {
  //         data![index] = r;
  //       }
  //       success = true;
  //       notifyListeners();
  //     },
  //   );
  //   return success;
  // }

  // Future<bool> deleteAddress(Map<String, dynamic> inputs) async {
  //   bool success = false;
  //   final result = await useCase.deleteAddress(inputs);
  //   result.fold(
  //     (l) {
  //       showToast(l.message!);
  //     },
  //     (r) {
  //       if (r == true) {
  //         data?.removeWhere((e) => e.id == inputs['id']);
  //         success = true;
  //         notifyListeners();
  //       }
  //     },
  //   );
  //   return success;
  // }

  List<TextFieldModel> addressInputs1 = [];
  List<TextFieldModel> addressInputs2 = [];

  final formKey = GlobalKey<FormState>();

  void rebuild() {
    notifyListeners();
  }

  bool isEdit = false;

  void goToAddAddressPage({AddressEntity? address}) {
    if (isEdit) {
      setAddress(address!);
    } else {
      isEdit = false;
      Constants.globalContext().read<AddressTypeProvider>().reset();
      reset();
      initAddressInputs();
    }
    navP(AddAddressPage());
  }

  LatLng? selectedLocation;
  // String? selectedLocationAddress;
  GoogleMapController? googleMapController;
}
