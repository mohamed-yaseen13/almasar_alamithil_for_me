import 'dart:async';

import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/helper_function.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/location.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_inputs_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/car/domain/usecases/car_use_cases.dart';
import 'package:almasar_alamithil/features/car/presentation/pages/car_page.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_operations.dart';
import 'package:almasar_alamithil/features/coupon/presentation/providers/coupon_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_inputs_operations.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/order_details/order_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_google_maps_webservices/places.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class CarDetailsProvider extends ChangeNotifier {
  CarEntity? data;

  Map<String, dynamic>? inputs;

  bool isError = false;

  final CarUseCases useCase;
  CarDetailsProvider(this.useCase);

  final TextEditingController productionText = TextEditingController();
  LatLng? latLng;
  Timer? timer;
  String get mapApi => LanguageProvider.translate('global', 'api_key');
  List<Prediction> predictions = [];
  CameraPosition? cameraPosition;
  void setCameraPosition(CameraPosition cameraPosition){
    this.cameraPosition = cameraPosition;
  }
  void cameraIdl(){
   if(cameraPosition!=null){
     latLng = cameraPosition!.target;
   }
  }

  bool get isStation => inputs?.containsKey('station') ?? false;

  void clear() {
    isError = false;
    data = null;
    notifyListeners();
  }

  Future<dynamic> getData() async {
    final result = await useCase.getCarDetails(inputs!);
    result.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        data = r;
      },
    );
    notifyListeners();
  }

  void goToPage([Map<String, dynamic>? inputs]) async {
    amIInCarPage = true;
    this.inputs = inputs;
    refresh();
    productionText.clear();
    Constants.globalContext().read<CreateOrderProvider>().initInputs();
    Constants.globalContext().read<ProfileProvider>().initInputsForCarPage();
    Constants.globalContext().read<CouponProvider>().initInputs();
    Constants.globalContext().read<OrderDetailsProvider>().clear();
    latLng = null;
    if(muCurrentLocation==null){
      loading();
    }
    latLng = await determinePosition();
    navPopLoading();
    navP(
      CarPage(),
      then: (v) async {
        await delay(300);
        clear();
        amIInCarPage = false;
      },
    );
  }

  Future<dynamic> refresh() async {
    clear();
    await getData();
  }

  PageController pageController = PageController();
  int currentIndex = 0;
  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  bool amIInCarPage = true;



  void rebuild() {
    notifyListeners();
  }

  GoogleMapController? controller;

  void createController(GoogleMapController controller) {
    this.controller = controller;
    notifyListeners();
  }
}
