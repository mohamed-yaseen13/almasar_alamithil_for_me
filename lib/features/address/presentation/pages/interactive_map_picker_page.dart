import 'package:almasar_alamithil/core/helper_function/location.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/map_back_button.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/map_center_pin.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/map_confirm_bottom_sheet.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/map_my_location_button.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class InteractiveMapPickerPage extends StatefulWidget {
  const InteractiveMapPickerPage({
    super.key,
    this.initialLocation,
    required this.onLocationPicked,
  });

  final LatLng? initialLocation;
  final void Function(LatLng position, String address) onLocationPicked;

  @override
  State<InteractiveMapPickerPage> createState() =>
      _InteractiveMapPickerPageState();
}

class _InteractiveMapPickerPageState extends State<InteractiveMapPickerPage> {
  GoogleMapController? _mapController;
  late LatLng _selectedLocation;
  String _addressText = '';
  bool _isLoadingAddress = false;

  @override
  void initState() {
    super.initState();
    _selectedLocation =
        widget.initialLocation ?? const LatLng(24.7136, 46.6753);
    _addressText = LanguageProvider.translate('global', 'loading');
    _fetchAddress(_selectedLocation);
    _moveToInitialLocation();
  }

  Future<void> _moveToInitialLocation() async {
    if (widget.initialLocation == null) {
      final currentLoc = await determinePosition(showMessage: false);
      setState(() {
        _selectedLocation = currentLoc;
      });
      _mapController?.animateCamera(CameraUpdate.newLatLngZoom(currentLoc, 15));
      _fetchAddress(currentLoc);
    }
  }

  Future<void> _fetchAddress(LatLng position) async {
    setState(() {
      _isLoadingAddress = true;
    });
    final address = await getAddressFromLatLng(position);
    if (mounted) {
      setState(() {
        _addressText = address;
        _isLoadingAddress = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _selectedLocation,
              zoom: 15,
            ),

            onMapCreated: (controller) {
              _mapController = controller;
            },
            onCameraMove: (position) {
              _selectedLocation = position.target;
            },
            onCameraIdle: () {
              _fetchAddress(_selectedLocation);
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
          ),
          const MapCenterPin(),
          Positioned(top: 48.h, left: 20.w, child: const MapBackButton()),
          Positioned(
            bottom: 240.h,
            right: 20.w,
            child: MapMyLocationButton(
              onPressed: () async {
                final currentLoc = await determinePosition(showMessage: false);
                _mapController?.animateCamera(
                  CameraUpdate.newLatLngZoom(currentLoc, 15),
                );
                setState(() {
                  _selectedLocation = currentLoc;
                });
                _fetchAddress(currentLoc);
              },
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: MapConfirmBottomSheet(
              addressText: _addressText,
              isLoadingAddress: _isLoadingAddress,
              onConfirm: () {
                widget.onLocationPicked(_selectedLocation, _addressText);
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
