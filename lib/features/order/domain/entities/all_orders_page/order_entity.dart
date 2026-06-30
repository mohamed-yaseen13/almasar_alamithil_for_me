import 'package:flutter/material.dart';

class OrderEntity {
  String carImage;
  String carName;
  String carModel;
  String status;
  String rentDateFrom;
  String rentDateTo;
  String location;
  double totalPrice;
  Color color;

  OrderEntity({
    required this.carImage,
    required this.carName,
    required this.carModel,
    required this.status,
    required this.rentDateFrom,
    required this.rentDateTo,
    required this.location,
    required this.totalPrice,
    required this.color,
  });
}
