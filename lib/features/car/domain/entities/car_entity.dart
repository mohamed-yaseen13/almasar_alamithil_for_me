class CarEntity {
  double oldPrice;
  double newPrice;
  String name;
  double rate;
  int passengers;
  String engineType;
  bool isFavorited;
  String image;

  CarEntity({
    required this.image,
    required this.isFavorited,
    required this.oldPrice,
    required this.newPrice,
    required this.name,
    required this.rate,
    required this.passengers,
    required this.engineType,
  });
}
