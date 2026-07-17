import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';

class SectionEntity {
  int id;
  String name;
  List<CarEntity> cars;

  SectionEntity({required this.id, required this.name, required this.cars});
}
