import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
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

  void goToPage([Map<String, dynamic>? inputs]) async {
    if (!ProfileProvider.isLogin) {
      await bottomSheetDialog(GuestDialog());
      return;
    }
    Constants.globalContext().read<AddressSelectorProvider>().reset();
    navP(AddressPage());
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  List<TextFieldModel> addressInputs1 = [];
  List<TextFieldModel> addressInputs2 = [];

  final formKey = GlobalKey<FormState>();

  void rebuild() {
    notifyListeners();
  }

  bool isEdit = false;
  AddressEntity? address;

  void goToAddAddressPage({AddressEntity? address}) {
    if (isEdit) {
      this.address = address;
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

  void addEditAddress(AddressEntity address) {
    int index = data?.indexWhere((e) => e.id == address.id) ?? -1;
    if (index == -1) {
      data!.insert(0, address);
    } else {
      data![index] = address;
    }
    notifyListeners();
  }

  void deleteAddressList(int id) {
    int index = data?.indexWhere((e) => e.id == id) ?? -1;
    if (index != -1) {
      data!.removeAt(index);
      notifyListeners();
    }
  }
}
