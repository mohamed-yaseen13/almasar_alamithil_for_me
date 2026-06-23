import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  void goTo() {
    navPARU(LoginPage());
  }
}
