import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/location.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/address/presentation/pages/interactive_map_picker_page.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

extension AddressMapOperations on AddressProvider {
  Future<void> initMap() async {
    if (selectedLocation == null) {
      final currentLoc = await determinePosition(showMessage: false);
      // final address = await getAddressFromLatLng(currentLoc);
      setLocation(
        currentLoc,
        // address
      );
    }
  }

  void setLocation(
    LatLng latlng,
    // String address
  ) {
    selectedLocation = latlng;
    // selectedLocationAddress = address;
    // final parts = address.split('،');
    // if (parts.length > 2) {
    // AddressExtensionProvider.addressData['city']!.text = parts.last.trim();
    // AddressExtensionProvider.addressData['street_name']!.text =
    // parts[parts.length - 2].trim();
    // } else if (parts.isNotEmpty) {
    // AddressExtensionProvider.addressData['street_name']!.text = parts.first
    // .trim();
    // }
    changeMapPosition();
    rebuild();
  }

  void onMapCreate(GoogleMapController? googleMapController) {
    this.googleMapController = googleMapController;
  }

  void changeMapPosition() {
    if (googleMapController != null) {
      googleMapController!.moveCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: selectedLocation!, zoom: 14),
        ),
      );
    }
  }

  Future<void> goToMapPage(BuildContext context) async {
    loading();
    await initMap();
    navPopLoading();
    navP(
      InteractiveMapPickerPage(
        initialLocation: selectedLocation,
        onLocationPicked: (latlng, address) {
          setLocation(
            latlng,
            // address
          );
        },
      ),
    );
  }
}
