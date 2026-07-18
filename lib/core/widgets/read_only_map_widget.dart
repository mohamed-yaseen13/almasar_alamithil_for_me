import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ReadOnlyMapWidget extends StatelessWidget {
  final double lat;
  final double lng;
  final double? height;
  final double? borderRadius;
  final void Function(GoogleMapController) onCreateMap;

  const ReadOnlyMapWidget({
    super.key,
    required this.lat,
    required this.lng,
    this.height,
    this.borderRadius,
    required this.onCreateMap,
  });

  @override
  Widget build(BuildContext context) {
    final position = LatLng(lat, lng);

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
      child: Container(
        height: height ?? 200.h,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300, width: 1.5),
          borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
        ),
        child: GoogleMap(
          key: ValueKey(position),
          initialCameraPosition: CameraPosition(target: position, zoom: 14),
          markers: {
            Marker(markerId: const MarkerId('location'), position: position),
          },
          onMapCreated: onCreateMap,
          zoomControlsEnabled: false,
          myLocationButtonEnabled: false,
          compassEnabled: false,
          mapToolbarEnabled: false,
          rotateGesturesEnabled: false,
          scrollGesturesEnabled: false,
          tiltGesturesEnabled: false,
          zoomGesturesEnabled: false,
        ),
      ),
    );
  }
}
