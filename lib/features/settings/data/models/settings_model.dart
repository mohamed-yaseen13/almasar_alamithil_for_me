import 'dart:io';

import 'package:almasar_alamithil/core/helper_function/convert.dart';
import '../../domain/entities/settings_entity.dart';

class SettingsModel extends SettingsEntity {
  SettingsModel({
    required super.id,
    required super.packageName,
    required super.appId,
    required super.whatsapp,
    required super.phone,
    required super.email,
    required super.tax,
    required super.delivery,
    required super.showCoupon,
    required super.showBranches,
    required super.terms,
    required super.privacy,
    required super.slogan,
    required super.about,
    required super.termsLink,
    required super.privacyLink,
    required super.aboutLink, required super.version, required super.mustUpdate, required super.facebook, required super.snapchat, required super.instagram, required super.x, required super.youtube, required super.tiktok, required super.linkedin, required super.activeStc, required super.activeTabby, required super.activeTamara, required super.applePayId, required super.activeApplePay, required super.activeCreateMap, required super.showLicense,
  });

  factory SettingsModel.fromJson(Map json) {
    return SettingsModel(
      id: json['id'],
      packageName: json['package_name'],
      appId: json['app_id'],
      whatsapp: json['whatsapp'],
      phone: json['phone'],
      email: json['email'],
      tax: convertDataToNum(json['tax']),
      delivery: convertStringToIntNull(json['delivery']),
      version: convertStringToInt(
        json[Platform.isIOS ? 'user_ios_version' : 'user_version'],
      ),
      mustUpdate: convertDataToBool(
        json[Platform.isIOS ? "must_update_user_ios" : 'must_update_user'],
      ),
      showCoupon: convertDataToBool(json['show_coupon']),
      showBranches: convertDataToBool(json['show_branches']),
      terms: json['terms'],
      privacy: json['privacy'],
      slogan: json['slogan'],
      about: json['about'],
      termsLink: json['terms_link'],
      privacyLink: json['privacy_link'],
      aboutLink: json['about_link'], facebook: json['facebook'],
      snapchat: json['snapchat'], instagram: json['instagram'],
      x: json['x'], youtube: json['youtube'],
      tiktok: json['tiktok'], linkedin: json['linkedin'],
      activeStc: convertDataToBool(json['active_stc']),
      activeTabby: convertDataToBool(json['active_tabby']),
      activeTamara: convertDataToBool(json['active_tamara']),
      applePayId: json['apple_pay_id'], activeApplePay: convertDataToBool(json['active_apple_pay']),
      activeCreateMap: convertDataToBool(json['active_create_map']),
      showLicense: convertDataToBool(json['show_license']),
    );
  }
}
