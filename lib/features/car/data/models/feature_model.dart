import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/car/domain/entities/feature_entity.dart';

class FeatureModel extends FeatureEntity {
  FeatureModel({
    required super.id,
    required super.icon,
    required super.isOption,
    required super.name,
  });

  factory FeatureModel.fromJson(Map json) {
    return FeatureModel(
      id: json['id'],
      icon: json['icon'],
      isOption: convertDataToBool(json['is_option']),
      name: json['name'],
    );
  }
}
