class ReviewTabEntity {
  int id;
  String name;
  bool isSelected;

  ReviewTabEntity({
    required this.id,
    required this.name,
    this.isSelected = false,
  });
}
