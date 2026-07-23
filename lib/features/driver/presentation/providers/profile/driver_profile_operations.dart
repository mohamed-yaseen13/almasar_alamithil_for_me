import 'dart:io';
import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/core/helper_function/image.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/driver/domain/entities/driver_entity.dart';
import 'package:almasar_alamithil/features/driver/presentation/providers/profile/driver_profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

extension DriverProfileOperations on DriverProfileProvider {
  Future<void> pickDriverImage() async {
    final XFile? pickedFile = await chooseMedia<XFile>();
    if (pickedFile != null) {
      updateImage(pickedFile);
    }
  }

  void updateImage(XFile image) {
    this.image = image;
    rebuild();
  }

  ImageProvider<Object> showDriverImage() {
    if (image != null) {
      return FileImage(File(image!.path));
    } else if (driverEntity != null &&
        driverEntity!.image != null &&
        driverEntity!.image!.isNotEmpty) {
      return CachedNetworkImageProvider(driverEntity!.image!);
    } else {
      return AssetImage(AppImages.userImagePlaceHolder);
    }
  }

  ImageProvider<Object> showAvataImage() {
    if (driverEntity != null &&
        driverEntity!.image != null &&
        driverEntity!.image!.isNotEmpty) {
      return CachedNetworkImageProvider(driverEntity!.image!);
    } else {
      return AssetImage(AppImages.logo);
    }
  }

  void initDriverInputs() {
    driverInputs = [
      TextFieldModel(
        key: 'phone',
        controller: TextEditingController(),
        textInputType: TextInputType.phone,
        validator: (value) => validatePhone(value),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.phoneIcon),
        ),
        hint: LanguageProvider.translate('auth', 'phone'),
        title: Text(
          LanguageProvider.translate('auth', 'phone'),
          style: Constants.globalContext().text.titleMedium!.copyWith(
            color: Constants.globalContext().colors.secondary,
          ),
        ),
      ),
      TextFieldModel(
        key: 'password',
        controller: TextEditingController(),
        textInputType: TextInputType.visiblePassword,
        validator: (value) => validatePassword(value),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(
            svg: AppImages.passwordIcon,
            color: Color(0xFF5B5B5B),
          ),
        ),
        hint: LanguageProvider.translate('auth', 'password'),
        title: Text(
          LanguageProvider.translate('auth', 'password'),
          style: Constants.globalContext().text.titleMedium!.copyWith(
            color: Constants.globalContext().colors.secondary,
          ),
        ),
      ),
    ];
  }

  void submit() {
    String nameError = '';
    for (var element in driverInputs) {
      if (!formKey.currentState!.validate()) {
        String? error = element.validator!(element.controller.text);
        if (error != null && error.isNotEmpty) {
          nameError += '$error\n';
        }
      }
    }
    if (nameError.isEmpty) {
      login();
    } else {
      showToast(nameError.trim());
    }
  }

  void login() async {
    Map<String, dynamic> data = {};
    for (var i in driverInputs) {
      data[i.key] = i.controller.text;
    }
    if (image != null) {
      data['image'] = await MultipartFile.fromFile(
        image!.path,
        filename: image!.name,
      );
    }
    loading();
    var response = await useCase.login(data);
    navPopLoading();
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) async {
        successLogin(driverEntity: r);
      },
    );
  }

  void successLogin({
    required DriverEntity driverEntity,
    bool isOrder = false,
  }) async {
    this.driverEntity = driverEntity;
    rebuild();
    if (driverEntity.token != null) {
      ApiHandel.getInstance.updateHeader(driverEntity.token!);
      sharedPreferences.setString('token', driverEntity.token!);
    }
    if (isOrder) {
      navPop();
    } else {
      Constants.globalContext().read<NavBarProvider>().goTo();
    }
  }

  Future<void> getProfile() async {
    var response = await useCase.getProfile();
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) {
        driverEntity = r;
        rebuild();
      },
    );
  }

  Future<void> logout() async {
    String? token = await FirebaseMessaging.instance.getToken();
    Map<String, dynamic> data = {};
    data['token'] = token;
    useCase.logout(data);
    successLogout();
  }

  void successLogout() {
    driverEntity = null;
    sharedPreferences.remove('token');
    rebuild();
    Constants.globalContext().read<NavBarProvider>().setIndex(0);
  }
}
