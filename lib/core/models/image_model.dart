import 'package:almasar_alamithil/core/models/image_entity.dart';

class ImageModel extends ImageEntity {
  ImageModel({required super.id, required super.image});

  factory ImageModel.fromJson(Map json) {
    return ImageModel(id: json['id'], image: json['image']);
  }
}
