import 'dart:io';
import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/extensions.dart';
import 'package:almasar_alamithil/core/helper_function/image.dart';
import 'package:almasar_alamithil/core/helper_function/text_form_field_validation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/auth/presentation/providers/profile/profile_provider.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

extension ProfileInputsOperations on ProfileProvider {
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
  BoxFit fit(){
    if ((userEntity != null &&
        userEntity!.image != null &&
        userEntity!.image!.isNotEmpty)|| image != null) {
      return BoxFit.cover;
    } else {
      return BoxFit.contain;
    }
  }

  ImageProvider<Object> showAvataImage() {
    if (userEntity != null &&
        userEntity!.image != null &&
        userEntity!.image!.isNotEmpty) {
      return CachedNetworkImageProvider(userEntity!.image!);
    } else {
      return AssetImage(AppImages.defaultLogo);
    }
  }
  BoxFit avatarFit(){
    if (userEntity != null &&
        userEntity!.image != null &&
        userEntity!.image!.isNotEmpty) {
      return BoxFit.cover;
    } else {
      return BoxFit.contain;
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
        readOnly: true,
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

  void setData() {
    if (userEntity != null) {
      final values = {
        'name': userEntity!.name,
        'email': userEntity!.email,
        'phone': userEntity!.phone,
      };

      for (final entry in values.entries) {
        if (!entry.value.isNullOrEmpty()) {
          userInputs.firstWhere((e) => e.key == entry.key).controller.text =
              entry.value!;
        }
      }
    }
    image = null;
    idCard = null;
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
}
