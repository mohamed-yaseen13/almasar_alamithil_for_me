import 'dart:convert';
import 'dart:io';

import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:almasar_alamithil/features/request_permission/request_permission_page.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../core/constants/constants.dart';
import '../../core/dialog/snack_bar.dart';
import '../../core/helper_function/helper_function.dart';

import '../../core/helper_function/location.dart';
import '../../core/helper_function/navigation.dart';
import '../language/presentation/provider/language_provider.dart';

class BackgroundProvider extends ChangeNotifier{

  bool inPage = false;
  late WebSocketChannel socket;
  bool isSocketConnected = false;

  int get driverId => Constants.globalContext().read<DriverProfileProvider>().driverEntity?.id??0;

  LocationSettings? locationSettings;
  bool backgroundLocationActive = false;
  Future<bool> locationPermission()async{
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.always){
      if(!backgroundLocationActive){
        startBackGround();
      }
      return true;
    }else{
      navP(const RequestPermissionPage(fromSplash: false,));
    }
    permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always;
  }

  Future determinePositionStream() async {
    bool locationsPermission = await locationPermission();
    if(locationsPermission){
      if(Platform.isAndroid){
        locationSettings = AndroidSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 5,
            forceLocationManager: true,
            foregroundNotificationConfig: const ForegroundNotificationConfig(
              notificationText:
              "Update location in background for driver tracking",
              notificationTitle: "Running in Background for update location",
              enableWakeLock: true,
            )
        );
      }else{
        locationSettings = AppleSettings(
          accuracy: LocationAccuracy.bestForNavigation,
          distanceFilter: 5,
          showBackgroundLocationIndicator: true,
          activityType: ActivityType.automotiveNavigation,
          allowBackgroundLocationUpdates: true,
        );
      }


      Geolocator.getPositionStream(locationSettings: locationSettings).listen((location) {
        DateTime current = DateTime.now();
        if(current.difference(now).inSeconds>5){
          now = current;

          Map<String,dynamic> data = {};
          data['lat'] = location.latitude;
          data['lng'] = location.longitude;
          data['heading'] = location.heading;
          data['id'] = driverId;
          String newLocation = jsonEncode({
            "event": "client-event",
            "channel": "track-$driverId",
            "data": data,
          });
          socket.sink.add(newLocation);
          print('send new location');
          // authProvider.updateLocation(LatLng(location.latitude, location.longitude),location.heading);

          // update location
        }
      });
    }else{
      await delay(10000).then((value) => determinePositionStream());
    }
  }

  void startBackGround()async{
    if(Platform.isAndroid){
      locationSettings = AndroidSettings(
          accuracy: LocationAccuracy.bestForNavigation,
          distanceFilter: 5,
          forceLocationManager: true,
          foregroundNotificationConfig: const ForegroundNotificationConfig(
            notificationText:
            "Update location in background for delivery tracking",
            notificationTitle: "Running in Background",
            enableWakeLock: true,
          )
      );
    }
    backgroundLocationActive = true;
    updateLocation();



  }

  void updateLocation()async{

    Position position = await determineMapPosition();

    Map<String,dynamic> data = {};
    data['lat'] = position.latitude;
    data['lng'] = position.longitude;
    data['heading'] = position.heading;
    data['id'] = driverId;
    String newLocation = jsonEncode({
      "event": "client-event",
      "channel": "track-$driverId",
      "data": data,
    });
    print('send new location');
    socket.sink.add(newLocation);

    determinePositionStream();
  }
  DateTime now = DateTime.now();

  Future<bool> startLocation()async{

    // print('starts');
    bool locationPermissionStatus = await locationPermission();
    if(!locationPermissionStatus){
      showToast(LanguageProvider.translate('validation', 'must_open_gps_for_orders'));
    }else{
      inPage = true;
      startSocketConnection();
    }
    return locationPermissionStatus;
  }

  void startSocketConnection() {
    if (isSocketConnected) return;

    socket = WebSocketChannel.connect(Uri.parse(Constants.webSocketLink));
    isSocketConnected = true;

    socket.stream.listen(
          (event) {
        final data = jsonDecode(event);

        if (data["event"] == "pusher:connection_established") {
          final subscribeData = {
            "event": "pusher:subscribe",
            "data": {"channel": "track-$driverId"},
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
          startSocketConnection();
        }
      },
      onDone: () async {
        isSocketConnected = false;
        closeConnection();
        debugPrint('socket error ');
        if (inPage) {
          await delay(1000);
          startSocketConnection();
        }
      },
      cancelOnError: true,
    );
  }


  void closeConnection() {
    if (isSocketConnected) {
      socket.sink.close(1000);
      isSocketConnected = false;
    }
  }
}