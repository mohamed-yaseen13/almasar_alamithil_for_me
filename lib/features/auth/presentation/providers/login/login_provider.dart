import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/login_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_operations.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier {
  bool isAcceptTerms = false;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> loginInputs = [];

  void rebuild() {
    notifyListeners();
  }

  void goTo() {
    initLoginInputs();
    navPARU(LoginPage());
  }
}
