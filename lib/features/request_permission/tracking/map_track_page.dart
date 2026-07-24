
import 'package:animated_marker/animated_marker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';




import '../../language/presentation/provider/language_provider.dart';
import 'map_track_provider.dart';

class MapTrackPage extends StatelessWidget {
  const MapTrackPage({super.key});

  @override
  Widget build(BuildContext context) {
    MapTrackProvider mapTrackProvider = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(LanguageProvider.translate('location', 'tracking')),
      ),
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: AnimatedMarker(
            staticMarkers: mapTrackProvider.staticMarkers,
            animatedMarkers: mapTrackProvider.markers,
            duration: const Duration(seconds: 3),
            fps: 30,
            curve: Curves.easeOut, // change the animation curve
            builder: (context, animatedMarkers) {
            return GoogleMap(
              initialCameraPosition: CameraPosition(target: mapTrackProvider.latLng!,
              zoom: 16),
              onMapCreated: (GoogleMapController controller) {
                mapTrackProvider.initController(controller);
              },
              markers: animatedMarkers,

            );
          }
        ),
      ),
    );
  }
}
