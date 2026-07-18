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
    required super.userVersion,
    required super.userIosVersion,
    required super.mustUpdateUser,
    required super.mustUpdateUserIos,
    required super.showCoupon,
    required super.showBranches,
    required super.terms,
    required super.privacy,
    required super.slogan,
    required super.about,
    required super.termsLink,
    required super.privacyLink,
    required super.aboutLink,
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
      userVersion: convertStringToInt(json['user_version']),
      userIosVersion: convertStringToInt(json['user_ios_version']),
      mustUpdateUser: convertDataToBool(json['must_update_user']),
      mustUpdateUserIos: convertDataToBool(json['must_update_user_ios']),
      showCoupon: convertDataToBool(json['show_coupon']),
      showBranches: convertDataToBool(json['show_branches']),
      terms: json['terms'],
      privacy: json['privacy'],
      slogan: json['slogan'],
      about: json['about'],
      termsLink: json['terms_link'],
      privacyLink: json['privacy_link'],
      aboutLink: json['about_link'],
    );
  }
}
