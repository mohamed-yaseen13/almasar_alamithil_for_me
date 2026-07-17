import 'package:almasar_alamithil/core/helper_function/convert.dart';

import '../../domain/entities/branch_entity.dart';

class BranchModel extends BranchEntity {
  BranchModel({
    required super.id,
    required super.lat,
    required super.lng,
    required super.googleLink,
    required super.phone,
    required super.workHours,
    required super.name,
    required super.address,
  });

  factory BranchModel.fromJson(Map json) {
    return BranchModel(
      id: json['id'],
      lng: convertDataToDouble(json['lng']),
      lat: convertDataToDouble(json['lat']),
      googleLink: json['google_link'],
      phone: json['phone'],
      workHours: json['work_hours'],
      name: json['name'],
      address: json['address'],
    );
  }
}
