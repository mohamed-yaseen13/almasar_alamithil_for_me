import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/dialog/success_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_type_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/zone/presentation/providers/areas_provider.dart';
import 'package:provider/provider.dart';

extension AddressSubmitOperations on AddressProvider {
  void submitCreateAddress() async {
    String nameError = '';
    if (selectedLocation == null) {
      nameError += LanguageProvider.translate('validation', 'address_required');
      nameError += '\n';
    }

    if (Constants.globalContext().read<AreasProvider>().selectedArea == null) {
      nameError += LanguageProvider.translate('validation', 'area_name');
      nameError += '\n';
    }

    for (var element in addressInputs1) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }

    if (Constants.globalContext().read<AddressTypeProvider>().selectedEntity ==
        null) {
      nameError += LanguageProvider.translate('validation', 'address_name');
      nameError += '\n';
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
      createAdress();
    } else {
      showToast(nameError.trim());
    }
  }

  void createAdress() async {
    Map<String, dynamic> data = {};

    data['lat'] = selectedLocation!.latitude;
    data['lng'] = selectedLocation!.longitude;

    data['area_id'] = Constants.globalContext().read<AreasProvider>().value();

    for (var i in addressInputs1) {
      data[i.key] = i.controller.text;
    }

    data['address_name'] =
        Constants.globalContext()
                .read<AddressTypeProvider>()
                .selectedEntity
                ?.name ==
            'add'
        ? addressInputs2
              .firstWhere((e) => e.key == 'address_name')
              .controller
              .text
        : Constants.globalContext()
              .read<AddressTypeProvider>()
              .selectedEntity
              ?.name;
    if (isEdit) {
      data['address_id'] = address!.id;
    }

    loading();

    final result = isEdit
        ? await useCase.editAddress(data)
        : await useCase.createAddress(data);

    navPopLoading();

    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        addEditAddress(r);
        successDialog(
          msg: "success_address",
          then: () {
            navPop();
          },
        );
      },
    );
  }

  void deleteAddress(int addressId) async {
    loading();

    final result = await useCase.deleteAddress({'address_id': addressId});

    navPopLoading();

    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        navPop();
        deleteAddressList(addressId);
        successDialog();
      },
    );
  }
}
