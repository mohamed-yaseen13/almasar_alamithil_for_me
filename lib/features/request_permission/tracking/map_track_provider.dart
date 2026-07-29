import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/helper_function/convert.dart';
import '../../../../core/helper_function/helper_function.dart';
import '../../../../core/helper_function/navigation.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/helper_function/location.dart';
import '../../../core/models/location_class.dart';
import '../../language/presentation/provider/language_provider.dart';
import 'map_track_page.dart';

class MapTrackProvider extends ChangeNotifier {
  LatLng? latLng;
  late WebSocketChannel socket;
  bool isSocketConnected = false;
  Timer? socketTimer;
  void closeConnection() {
    socketTimer?.cancel();
    if (isSocketConnected) {
      socket.sink.close(1000);
      isSocketConnected = false;
    }
  }

  GoogleMapController? mapController;
  BitmapDescriptor? bitmapDescriptor;
  Set<Marker> markers = {};
  late String name;
  late LocationClass locationClass;

  late int deliveryId;
  Set<Marker> staticMarkers = {};
  late int id;
  void goToMapTrackPage({
    required double lat,
    required double lng,
    required String name,
    required LocationClass locationClass,
    required int id,
    required int deliveryId,
  }) async {
    this.deliveryId = deliveryId;
    this.id = id;
    this.locationClass = locationClass;
    this.name = name;
    latLng = LatLng(lat, lng);
    startSocket();
    bitmapDescriptor = await BitmapDescriptor.asset(
      const ImageConfiguration(),
      AppImages.carMap,
      width: 25,
    );

    staticMarkers.add(
      Marker(
        markerId: MarkerId("address"),
        position: LatLng(
          locationClass.lat.toDouble(),
          locationClass.lng.toDouble(),
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(title: locationClass.name),
      ),
    );
    LatLng address = LatLng(locationClass.lat, locationClass.lng);
    double km = calculateDistance(latLng!, address);
    String time = '${(km * 4).toInt()} ~ ${(km * 6).toInt()}';
    String calcDistance =
        LanguageProvider.translate('location', 'calc_distance')
            .replaceAll('*time*', time)
            .replaceAll('*distance*', (km * 1.4).toStringAsFixed(2));
    markers.add(
      Marker(
        markerId: const MarkerId("delivery"),
        position: LatLng(lat, lng),
        icon: bitmapDescriptor!,
        anchor: Offset(0.5, 0.5),
        infoWindow: InfoWindow(title: calcDistance),
      ),
    );
    inPage = true;
    navP(
      MapTrackPage(),
      then: (val) {
        clear();
        inPage = false;
      },
    );
  }

  void clear() async {
    await delay(300);
    latLng = null;
    socket.sink.close(1000);
    markers.clear();
    staticMarkers.clear();
    mapController = null;
    socket.sink.close();
  }

  bool inPage = false;

  void startSocket() async {
    final wsUrl = Uri.parse(Constants.webSocketLink);
    socket = WebSocketChannel.connect(wsUrl);

    await socket.ready;

    socket.stream.listen(
      (event) {
        final data = jsonDecode(event);
        if (data["event"] == "track" || data["event"] == "client-event") {
          try {
            Map messageData = data["data"] is String
                ? jsonDecode(data["data"])
                : data["data"];
            latLng = LatLng(
              convertDataToDouble(messageData['lat']),
              convertDataToDouble(messageData['lng']),
            );
            LatLng address = LatLng(locationClass.lat, locationClass.lng);
            double km = calculateDistance(latLng!, address);
            String time = '${(km * 4).toInt()} ~ ${(km * 6).toInt()}';
            String calcDistance =
                LanguageProvider.translate('location', 'calc_distance')
                    .replaceAll('*time*', time)
                    .replaceAll('*distance*', (km * 1.4).toStringAsFixed(2));
            final marker = Marker(
              markerId: MarkerId("delivery"),
              position: latLng!,
              icon: bitmapDescriptor!,
              flat: true,
              anchor: Offset(0.5, 0.5),
              infoWindow: InfoWindow(title: calcDistance),
              rotation: convertDataToDouble(messageData['heading']),
            );
            markers = {marker};
            notifyListeners();
            _setMarkersAndMoveCamera();
            log('move');
          } catch (e, l) {
            log('$l');
            log('$e');
          }
        }
        if (data["event"] == "pusher:connection_established") {
          log('connected');
          socketTimer = Timer.periodic(const Duration(seconds: 22), (_) {
            socket.sink.add(jsonEncode({"event": "pusher:ping"}));
          });
          final subscribeData = {
            "event": "pusher:subscribe",
            "data": {"channel": "track-$deliveryId"},
          };
          socket.sink.add(jsonEncode(subscribeData));
        }
        if (data["event"] == "pusher:ping") {
          final pongResponse = {"event": "pusher:pong"};
          socket.sink.add(jsonEncode(pongResponse));
        }
      },
      onError: (error) async {
        isSocketConnected = false;
        closeConnection();
        debugPrint('socket error ');
        debugPrint(error.toString());
        if (inPage) {
          await delay(1000);
          startSocket();
        }
      },
      onDone: () async {
        isSocketConnected = false;
        closeConnection();
        debugPrint('socket error ');
        if (inPage) {
          await delay(1000);
          startSocket();
        }
      },
      cancelOnError: true,
    );
  }

  void initController(GoogleMapController controller) {
    mapController = controller;
    _setMarkersAndMoveCamera();
  }

  void _setMarkersAndMoveCamera() {
    if (mapController == null) return;

    LatLng point1 = latLng!;
    LatLng point2 = LatLng(
      locationClass.lat.toDouble(),
      locationClass.lng.toDouble(),
    );

    LatLngBounds bounds = LatLngBounds(
      southwest: LatLng(
        point1.latitude < point2.latitude ? point1.latitude : point2.latitude,
        point1.longitude < point2.longitude
            ? point1.longitude
            : point2.longitude,
      ),
      northeast: LatLng(
        point1.latitude > point2.latitude ? point1.latitude : point2.latitude,
        point1.longitude > point2.longitude
            ? point1.longitude
            : point2.longitude,
      ),
    );
    CameraUpdate cameraUpdate = CameraUpdate.newLatLngBounds(bounds, 100);
    mapController?.animateCamera(cameraUpdate);
    notifyListeners();
  }
}
