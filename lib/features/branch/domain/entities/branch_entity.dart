import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:flutter/material.dart';

import '../../../../core/models/location_class.dart';

class BranchEntity implements LocationClass{
  @override
  int id;
  @override
  double lat;
  @override
  double lng;
  String googleLink;
  String phone;
  String workHours;
  @override
  String name;
  String address;

  BranchEntity({
    required this.id,
    required this.lat,
    required this.lng,
    required this.googleLink,
    required this.phone,
    required this.workHours,
    required this.name,
    required this.address,
  });

  List<Map<String, String>> get branchDetails {
    return [
      {'icon': AppImages.branchAddressIcon, 'text': address},
      {'icon': AppImages.branchTimeIcon, 'text': workHours},
      {'icon': AppImages.branchPhoneIcon, 'text': phone},
    ];
  }
}

class StatusEntity {
  String name;
  Color color;

  StatusEntity({required this.name, required this.color});
}
