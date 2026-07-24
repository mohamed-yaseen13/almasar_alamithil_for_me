import 'dart:developer';
import 'package:almasar_alamithil/core/dialog/confirm_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';
import '../../../../order/presentation/providers/create_order/create_order_provider.dart';
import '../../../../order/presentation/providers/create_order/create_order_submit_operations.dart';
import '../../../../request_permission/background_provider.dart';

extension ProfileOperations on ProfileProvider {
  void submit() {
    String nameError = '';
    for (var element in userInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }
    if (nameError.isEmpty) {
      updateProfile();
    } else {
      showToast(nameError.trim());
    }
  }

  Future<void> updateProfile() async {
    Map<String, dynamic> data = {};
    for (var element in userInputs) {
      data[element.key] = element.controller.text;
    }
    if (image != null) {
      data['image'] = await MultipartFile.fromFile(
        image!.path,
        filename: image!.name,
      );
    }
    if (idCard != null) {
      data['id_card'] = await MultipartFile.fromFile(
        idCard!.path,
        filename: idCard!.name,
      );
    }
    loading();
    var response = await authUseCases.updateProfile(data);
    navPopLoading();
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) async {
        successLogin(userEntity: r);
      },
    );
  }

  void successLogin({
    required UserEntity userEntity,
    bool isOrder = false,
  }) async {
    sharedPreferences.setString('user_type', 'user');
    this.userEntity = userEntity;
    rebuild();
    if (userEntity.token != null) {
      ApiHandel.getInstance.updateHeader(userEntity.token!);
      sharedPreferences.setString('token', userEntity.token!);
    }
    if (isOrder) {
      Constants.globalContext().read<AddressProvider>().refresh();
      navPop();
      Constants.globalContext()
          .read<CreateOrderProvider>()
          .submitCreatingOrder();
    } else {
      Constants.globalContext().read<NavBarProvider>().goTo();
    }
  }

  Future<void> getProfile() async {
    var response = await authUseCases.getProfile();
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) {
        userEntity = r;
        rebuild();
      },
    );
  }

  Future<void> refreshToken() async {
    String? token = sharedPreferences.getString('token');
    Map<String, dynamic> data = {};
    data['token'] = token;
    var response = await authUseCases.refreshToken(data);
    response.fold(
      (l) {
        log('REFRESH TOKEN FAILED: ${l.message}');
        showToast(l.message ?? "");
        sharedPreferences.remove('token');
        sharedPreferences.remove('user_type');
      },
      (r) {
        ApiHandel.getInstance.updateHeader(r);
        sharedPreferences.setString('token', r);
      },
    );
  }

  Future<void> logout() async {
    String? token = await FirebaseMessaging.instance.getToken();
    Map<String, dynamic> data = {};
    data['token'] = token;
    authUseCases.logout(data);
    successLogout();
  }

  void successLogout() {
    userEntity = null;
    sharedPreferences.remove('token');
    sharedPreferences.remove('user_type');
    rebuild();
    Constants.globalContext().read<NavBarProvider>().setIndex(0);
    var backGround = Provider.of<BackgroundProvider>(Constants.globalContext(),listen: false);
    backGround.inPage = false;
    backGround.closeConnection();
  }

  void deleteAccount() async {
    navPop();
    final result = await authUseCases.deleteAccount();
    result.fold((l) => showToast(l.message!), (r) => successLogout());
  }

  void confirmDeleteAccount() {
    confirmDialog(
      title: LanguageProvider.translate('auth', 'delete_account_title'),
      confirm: LanguageProvider.translate('auth', 'delete_account'),
      confirmTap: () => deleteAccount(),
    );
  }
}
