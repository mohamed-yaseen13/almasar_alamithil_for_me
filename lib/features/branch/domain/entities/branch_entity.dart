import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class BranchEntity {
  int id;
  String name;
  String location;
  String address;
  String workHours;
  String phone;
  StatusEntity status;

  BranchEntity({
    required this.id,
    required this.name,
    required this.location,
    required this.address,
    required this.workHours,
    required this.phone,
    required this.status,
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
