import '../../domain/entities/rental_condition_entity.dart';

class RentalConditionModel extends RentalConditionEntity {
  const RentalConditionModel({required super.id, required super.name});

  factory RentalConditionModel.fromJson(Map json) =>
      RentalConditionModel(id: json['id'], name: json['name']);
}
