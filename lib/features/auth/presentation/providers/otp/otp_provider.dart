import 'dart:async';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/otp_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';

class OtpProvider extends ChangeNotifier {
  Timer? timer;
  int counter = 60;

  final formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();

  late String phone;
  String? hashedCode;

  bool isOrder = false;

  CarEntity? car;

  void rebuild() {
    notifyListeners();
  }

  void goTo(String phone, {CarEntity? car}) {
    this.car = car;
    reset();
    setPhone(phone);
    // sendOtpCode();
    navP(OtpPage());
    startTimer();
  }
}
