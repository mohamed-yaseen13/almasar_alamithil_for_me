import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/guest_dialog.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:almasar_alamithil/features/auth/domain/usecases/auth_use_cases.dart';
import 'package:almasar_alamithil/features/auth/presentation/pages/profile_page.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_inputs_operations.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileProvider extends ChangeNotifier {
  XFile? image;
  final formKey = GlobalKey<FormState>();
  List<TextFieldModel> userInputs = [];
  XFile? idCard;
  UserEntity? userEntity;

  static bool get isLogin => sharedPreferences.getString('token') != null;

  final AuthUseCases authUseCases;
  ProfileProvider(this.authUseCases);

  void rebuild() {
    notifyListeners();
  }

  void goTo({String? text}) async {
    if (!isLogin) {
      await bottomSheetDialog(GuestDialog());
      return;
    }
    initInputs();
    navP(ProfilePage(text: text, isUpdate: true),then: (a){
      idCard = null;
    });
  }
}
