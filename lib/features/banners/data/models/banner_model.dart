import 'package:almasar_alamithil/core/helper_function/convert.dart';

import '../../domain/entities/banner_entity.dart';

class BannerModel extends BannerEntity {
  BannerModel({
    required super.id,
    required super.image,
    required super.url,
    required super.carId,
  });

  factory BannerModel.fromJson(Map json) {
    return BannerModel(
      id: json['id'],
      image: json['image'],
      url: json['url'],
      carId: convertStringToIntNull(json['car_id']),
    );
  }
}
