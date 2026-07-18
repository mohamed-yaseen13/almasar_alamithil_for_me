class SettingsEntity {
  int id;
  String? packageName;
  String? appId;
  String? whatsapp;
  String? phone;
  String? email;
  num tax;
  int? delivery;
  int userVersion;
  int userIosVersion;
  bool mustUpdateUser;
  bool mustUpdateUserIos;
  bool showCoupon;
  bool showBranches;
  String? terms;
  String? privacy;
  String? slogan;
  String? about;
  String? termsLink;
  String? privacyLink;
  String? aboutLink;

  SettingsEntity({
    required this.id,
    required this.packageName,
    required this.appId,
    required this.whatsapp,
    required this.phone,
    required this.email,
    required this.tax,
    required this.delivery,
    required this.userVersion,
    required this.userIosVersion,
    required this.mustUpdateUser,
    required this.mustUpdateUserIos,
    required this.showCoupon,
    required this.showBranches,
    required this.terms,
    required this.privacy,
    required this.slogan,
    required this.about,
    required this.termsLink,
    required this.privacyLink,
    required this.aboutLink,
  });
}
