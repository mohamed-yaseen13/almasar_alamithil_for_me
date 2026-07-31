class ProfileSettingEntity {
  String icon;
  String name;
  String? tail;
  Function() onTap;
  bool haveArrow;


  ProfileSettingEntity({
    required this.icon,
    required this.name,
    this.tail,
    required this.onTap,
    this.haveArrow = true,
  });
}
