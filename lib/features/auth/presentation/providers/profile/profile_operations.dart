import 'dart:developer';
import 'dart:io';
import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/core/dialog/snack_bar.dart';
import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/image.dart';
import 'package:almasar_alamithil/core/helper_function/loading.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/helper_function/prefs.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_operations.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/otp/otp_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/auth/presentation/widgets/otp/otp_bottom_sheet_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/nav/presentation/providers/nav_bar_provider.dart';
import 'package:almasar_alamithil/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../../core/constants/constants.dart';

extension ProfileOperations on ProfileProvider {
  Future<void> pickProfileImage() async {
    final XFile? pickedFile = await chooseMedia<XFile>();
    if (pickedFile != null) {
      updateImage(pickedFile);
    }
  }

  void updateImage(XFile image) {
    this.image = image;
    rebuild();
  }

  ImageProvider<Object> showUserImage() {
    if (image != null) {
      return FileImage(File(image!.path));
    } else if (userEntity != null &&
        userEntity!.image != null &&
        userEntity!.image!.isNotEmpty) {
      return CachedNetworkImageProvider(userEntity!.image!);
    } else {
      return AssetImage(AppImages.userImagePlaceHolder);
    }
  }

  ImageProvider<Object> showAvataImage() {
    if (userEntity != null &&
        userEntity!.image != null &&
        userEntity!.image!.isNotEmpty) {
      return CachedNetworkImageProvider(userEntity!.image!);
    } else {
      return AssetImage(AppImages.logo);
    }
  }

  void initInputs() {
    userInputs = [
      TextFieldModel(
        key: 'name',
        controller: TextEditingController(),
        validator: (value) => validateName(value),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.userIcon),
        ),
        hint: LanguageProvider.translate('auth', 'full_name'),
        title: Text(
          LanguageProvider.translate('auth', 'name'),
          style: Constants.globalContext().text.titleMedium!.copyWith(
            color: Constants.globalContext().colors.secondary,
          ),
        ),
      ),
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
        key: 'email',
        controller: TextEditingController(),
        textInputType: TextInputType.emailAddress,
        next: false,
        validator: (value) => validateEmail(value),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.emailIcon),
        ),
        hint: LanguageProvider.translate('auth', 'email'),
        title: Text(
          LanguageProvider.translate('auth', 'email'),
          style: Constants.globalContext().text.titleMedium!.copyWith(
            color: Constants.globalContext().colors.secondary,
          ),
        ),
      ),
    ];
    setData();
  }

  void initInputsForCarPage() {
    userInputs = [
      TextFieldModel(
        key: 'name',
        controller: TextEditingController(),
        validator: (value) => validateName(value),
        prefix: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: SvgWidget(svg: AppImages.userIcon),
        ),
        hint: LanguageProvider.translate('auth', 'full_name'),
        title: Text(
          LanguageProvider.translate('auth', 'name'),
          style: Constants.globalContext().text.titleMedium!.copyWith(
            color: Constants.globalContext().colors.secondary,
          ),
        ),
      ),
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
    ];
  }

  Future<void> pickLicense() async {
    final XFile? pickedFile = await chooseMedia<XFile>();
    if (pickedFile != null) {
      updateLicense(pickedFile);
    }
  }

  void updateLicense(XFile idCard) {
    this.idCard = idCard;
    rebuild();
  }

  Widget showLicense() {
    if (idCard != null) {
      return Image.file(
        File(idCard!.path),
        width: 343.w,
        height: 175.h,
        fit: BoxFit.cover,
      );
    } else if (userEntity != null &&
        userEntity!.idCard != null &&
        userEntity!.idCard!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: userEntity!.idCard!,
        width: 343.w,
        height: 175.h,
        fit: BoxFit.cover,
      );
    } else {
      return SizedBox(
        width: 343.w,
        height: 175.h,
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(16.r),
            color: Constants.globalContext().colors.secondary.withAlpha(40),
            dashPattern: [16, 16],
            strokeWidth: 5.w,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgWidget(svg: AppImages.licenseIcon),
                Text(
                  LanguageProvider.translate('auth', 'pick_license'),
                  style: Constants.globalContext().text.bodyMedium!.copyWith(
                    fontSize: 16.sp,
                    color: Color(0xFF444444),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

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
    String? token = sharedPreferences.getString('token') ?? '123';
    data['token'] = token;
    loading();
    var response = await authUseCases.updateProfile(data);
    navPopLoading();
    response.fold(
      (l) {
        showToast(l.message ?? "");
      },
      (r) async {
        if (!ProfileProvider.isLogin) {
          Constants.globalContext().read<OtpProvider>().initOtp(
            userInputs.firstWhere((e) => e.key == 'phone').controller.text,
          );
          await bottomSheetDialog(OtpBottomSheetWidget());
        }
        successLogin(userEntity: r);
      },
    );
  }

  void successLogin({
    required UserEntity userEntity,
    bool isOrder = false,
  }) async {
    this.userEntity = userEntity;
    rebuild();
    if (userEntity.token != null) {
      ApiHandel.getInstance.updateHeader(userEntity.token!);
      sharedPreferences.setString('token', userEntity.token!);
    }
    if (isOrder) {
      navPop();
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
      },
      (r) {
        ApiHandel.getInstance.updateHeader(r);
        sharedPreferences.setString('token', r);
      },
    );
  }

  void setData() {
    if (userEntity != null) {
      if (!userEntity!.name.isNullOrEmpty()) {
        userInputs.firstWhere((e) => e.key == 'name').controller.text =
            userEntity!.name!;
      }
      if (!userEntity!.email.isNullOrEmpty()) {
        userInputs.firstWhere((e) => e.key == 'email').controller.text =
            userEntity!.email!;
      }
      if (!userEntity!.phone.isNullOrEmpty()) {
        userInputs.firstWhere((e) => e.key == 'phone').controller.text =
            userEntity!.phone;
      }
    }
    image = null;
    idCard = null;
  }

  Future<void> logout() async {
    String? token = sharedPreferences.getString('token');
    Map<String, dynamic> data = {};
    data['token'] = token;
    loading();
    var response = await authUseCases.logout(data);
    navPopLoading();
    response.fold(
      (l) {
        showToast(l.message!);
      },
      (r) {
        userEntity = null;
        sharedPreferences.remove('token');
        rebuild();
        Constants.globalContext().read<OnboardingProvider>().goTo();
        Constants.globalContext().read<NavBarProvider>().setIndex(0);
      },
    );
  }
}
