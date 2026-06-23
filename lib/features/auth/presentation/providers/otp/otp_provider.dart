import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/otp_page.dart';
import 'package:flutter/material.dart';

class OtpProvider extends ChangeNotifier {
  void goTo(String phone) {
    navP(OtpPage());
  }
}
