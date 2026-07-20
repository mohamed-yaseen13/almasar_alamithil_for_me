import 'dart:async';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/otp_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:flutter/material.dart';

class OtpProvider extends ChangeNotifier {
  Timer? timer;
  int counter = 60;

  final formKey = GlobalKey<FormState>();
  TextEditingController otpController = TextEditingController();

  late String phone;

  final AuthUseCases authUseCases;
  OtpProvider(this.authUseCases);

  bool isOrder = false;

  void rebuild() {
    notifyListeners();
  }

  void goTo(String phone) {
    initOtp(phone);
    isOrder = false;
    navP(OtpPage());
  }
}
