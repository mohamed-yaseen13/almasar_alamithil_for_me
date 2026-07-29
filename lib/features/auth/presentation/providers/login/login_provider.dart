import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/login_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/login/login_operations.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_operations.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginProvider extends ChangeNotifier {
  bool isAcceptTerms = false;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> loginInputs = [];

  String type = 'user';

  void changeType() {
    if (type == 'user') {
      type = 'driver';
    } else {
      type = 'user';
    }
    notifyListeners();
  }

  String get oppositeType => type == 'user' ? 'driver' : "user";
  bool get isUser => type == 'user';

  void rebuild() {
    notifyListeners();
  }

  void goTo() {
    initLoginInputs();
    Constants.globalContext().read<DriverProfileProvider>().initDriverInputs();
    navP(LoginPage());
  }

  static bool get isUserType =>
      (sharedPreferences.getString('user_type') ?? "user") == 'user';
}
