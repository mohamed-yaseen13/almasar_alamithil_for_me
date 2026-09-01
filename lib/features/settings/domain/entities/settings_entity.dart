class SettingsEntity {
  int id;
  String? packageName;
  String? appId;
  String? whatsapp;
  String? phone;
  String? email;
  num tax;
  int? delivery;
  num openKilometerPrice;
  num childSeatPrice;
  int version;
  bool mustUpdate;
  bool showCoupon;
  bool showBranches;
  String? terms;
  String? privacy;
  String? slogan;
  String? about;
  String? termsLink;
  String? privacyLink;
  String? aboutLink;
  String? adText;
  String? adColor;
  String? adTextColor;
  String? facebook,
      instagram,
      x,
      youtube,
      tiktok,
      snapchat,
      linkedin,
      applePayId;
  bool activeStc,
      activeTabby,
      activeTamara,
      activeApplePay,
      activeCreateMap,
      showLicense;

  SettingsEntity({
    required this.id,
    required this.packageName,
    required this.appId,
    required this.activeApplePay,
    required this.whatsapp,
    required this.phone,
    required this.email,
    required this.tax,
    required this.delivery,
    required this.openKilometerPrice,
    required this.childSeatPrice,
    required this.version,
    required this.mustUpdate,
    required this.showCoupon,
    required this.showBranches,
    required this.terms,
    required this.privacy,
    required this.slogan,
    required this.about,
    required this.termsLink,
    required this.privacyLink,
    required this.activeCreateMap,
    required this.aboutLink,
    required this.adText,
    required this.adColor,
    required this.adTextColor,
    required this.facebook,
    required this.snapchat,
    required this.instagram,
    required this.x,
    required this.youtube,
    required this.tiktok,
    required this.linkedin,
    required this.activeStc,
    required this.activeTabby,
    required this.activeTamara,
    required this.applePayId,
    required this.showLicense,
  });
  bool get hasSocial {
    return facebook != null ||
        instagram != null ||
        x != null ||
        youtube != null ||
        tiktok != null ||
        snapchat != null ||
        linkedin != null;
  }
}
