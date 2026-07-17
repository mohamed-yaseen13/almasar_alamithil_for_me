class BannerEntity {
  int id;
  String image;
  String? url;
  int? carId;

  BannerEntity({
    required this.carId,
    required this.id,
    required this.image,
    required this.url,
  });
}
