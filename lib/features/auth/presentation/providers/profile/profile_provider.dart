import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/profile_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_operations.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileProvider extends ChangeNotifier {
  XFile? image;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> userInputs = [];
  XFile? license;

  UserEntity? userEntity;

  static bool get isLogin => sharedPreferences.getString('token') != null;

  void rebuild() {
    notifyListeners();
  }

  void goTo({String? text}) {
    initInputs();
    navP(ProfilePage(text: text));
  }
}
