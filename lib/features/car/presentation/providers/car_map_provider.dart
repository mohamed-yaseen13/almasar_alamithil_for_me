import 'dart:async';
import 'dart:developer';
import 'package:almasar_alamithil/features/car/presentation/providers/car_details_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_google_maps_webservices/places.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/helper_function/loading.dart';
import '../../../../core/helper_function/prefs.dart';

extension CarMapProvider on CarDetailsProvider {
  void onTextChanged(String v) {
    timer?.cancel();
    timer = Timer(Duration(seconds: 1), () async {
      if (productionText.text.isNotEmpty) {
        FocusScope.of(Constants.globalContext()).unfocus();
        predictions = await getPlaces();
        rebuild();
      }
      timer?.cancel();
    });
  }

  Future<List<Prediction>> getPlaces() async {
    List<Prediction> list = [];
    loading();
    try {
      String lang = sharedPreferences.getString('language_code') ?? 'ar';
      Response response = await Dio().get(
        "https://maps.googleapis.com/maps/api/place/autocomplete/json?input=${productionText.text}&language=$lang"
        "&key=$mapApi",
      );
      if (response.statusCode == 200) {
        List data = response.data['predictions'];
        for (var i in data) {
          list.add(Prediction.fromJson(i));
        }
      }
    } catch (e) {
      log(e.toString());
    }
    navPopLoading();
    return list;
  }

  Future<Null> displayPrediction(Prediction p) async {
    Response response = await Dio().get(
      "https://maps.googleapis.com/maps/api/place/details/json?place_id=${p.placeId}&key=$mapApi",
    );
    if (response.statusCode == 200) {
      final json = response.data;
      final location = json['result']['geometry']['location'];
      latLng = LatLng(location['lat'], location['lng']);
    }

    if (latLng != null) {
      controller?.moveCamera(CameraUpdate.newLatLng(latLng!));
    }
    predictions.clear();
    log('done');
    rebuild();
  }
}
