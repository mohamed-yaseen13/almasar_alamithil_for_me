import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/models/user_info_class.dart';
import 'package:almasar_alamithil/features/address/data/models/address_model.dart';
import 'package:almasar_alamithil/features/auth/data/models/user_model.dart';
import 'package:almasar_alamithil/features/branch/data/models/branch_model.dart';
import 'package:almasar_alamithil/features/car/data/models/car_model.dart';
import 'package:almasar_alamithil/features/driver/data/models/driver_model.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_entity.dart';
import 'package:almasar_alamithil/features/order/domain/entities/order_status.dart';
import 'package:almasar_alamithil/features/station/data/models/station_model.dart';

class OrderModel extends OrderEntity {
  OrderModel({
    required super.id,
    required super.userId,
    required super.carId,
    required super.addressId,
    required super.stationId,
    required super.branchId,
    required super.date,
    required super.duration,
    required super.type,
    required super.time,
    required super.coupon,
    required super.price,
    required super.subTotal,
    required super.discount,
    required super.tax,
    required super.deliveryCost,
    required super.total,
    required super.openKilometer,
    required super.openKilometerPrice,
    required super.openKilometerTotal,
    required super.childSeat,
    required super.childSeatPrice,
    required super.childSeatTotal,
    required super.addonsTotal,
    required super.paymentMethod,
    required super.paid,
    required super.status,
    required super.extendDuration,
    required super.extraPrice,
    required super.extraSubTotal,
    required super.extraTax,
    required super.extraTotal,
    required super.extraOpenKilometerTotal,
    required super.extraChildSeatTotal,
    required super.extraAddonsTotal,
    required super.finalSubTotal,
    required super.finalTax,
    required super.finalTotal,
    required super.finalAddonsTotal,
    required super.car,
    required super.station,
    required super.address,
    required super.branch,
    required super.rate,
    required super.startAt,
    required super.endAt,
    required super.features,
    required super.userInfoClass,
    required super.ino,
  });

  factory OrderModel.fromJson(Map json) {
    CarModel car = CarModel.fromJson(json['car']);

    StationModel? station;

    if (json.containsKey('station') && json['station'] != null) {
      station = StationModel.fromJson(json['station']);
    }

    AddressModel? address;

    if (json.containsKey('address') && json['address'] != null) {
      address = AddressModel.fromJson(json['address']);
    }

    BranchModel? branch;

    if (json.containsKey('branch') && json['branch'] != null) {
      branch = BranchModel.fromJson(json['branch']);
    }

    num? deliveryCost;
    if (json.containsKey('delivery_cost')) {
      deliveryCost = convertDataToNumNull(json['delivery_cost']);
    }
    UserModel? user;
    if (json.containsKey('user') && json['user'] != null) {
      user = UserModel.fromJson(json['user']);
    }
    DriverModel? driver;

    if (json.containsKey('driver') && json['driver'] != null) {
      driver = DriverModel.fromJson(json['driver']);
    }
    UserInfoClass? userInfoClass = (user ?? driver);

    final finalDuration =
        convertStringToIntNull(json['extend_duration']) == null
        ? convertStringToInt(json['duration'])
        : convertStringToInt(json['extend_duration']) +
              convertStringToInt(json['duration']);

    bool isRated = false;
    if (json.containsKey('rate') && json['rate'] != null) {
      isRated = true;
    }
    List<String> features = [];
    if (json.containsKey('features') && json['features'] != null) {
      for (var i in json['features']) {
        features.add(i['name']);
      }
    }

    return OrderModel(
      id: json['id'],
      userId: json['user_id'],
      carId: json['car_id'],
      addressId: convertStringToIntNull(json['address_id']),
      stationId: convertStringToIntNull(json['station_id']),
      branchId: convertStringToIntNull(json['branch_id']),
      date: json['date'],
      duration: finalDuration,
      type: json['type'],
      time: json['time'],
      coupon: json['coupon'],
      price: convertDataToNum(json['price']),
      subTotal: convertDataToNum(json['sub_total']),
      discount: convertDataToNumNull(json['discount']),
      tax: convertDataToNum(json['tax']),
      deliveryCost: deliveryCost,
      total: convertDataToNum(json['total']),
      openKilometer: convertDataToBool(json['open_kilometer']),
      openKilometerPrice: convertDataToNum(json['open_kilometer_price']),
      openKilometerTotal: convertDataToNum(json['open_kilometer_total']),
      childSeat: convertDataToBool(json['child_seat']),
      childSeatPrice: convertDataToNum(json['child_seat_price']),
      childSeatTotal: convertDataToNum(json['child_seat_total']),
      addonsTotal: convertDataToNum(json['addons_total']),
      paymentMethod: json['payment_method'],
      paid: convertDataToBool(json['paid']),
      startAt: DateTime.parse(json['start_at']),
      endAt: DateTime.parse(json['end_at']),
      status: OrderStatus.getFromString(json['status']),
      extendDuration: convertStringToIntNull(json['extend_duration']),
      extraPrice: convertDataToNumNull(json['extra_price']),
      extraSubTotal: convertDataToNumNull(json['extra_sub_total']),
      extraTax: convertDataToNumNull(json['extra_tax']),
      extraTotal: convertDataToNumNull(json['extra_total']),
      extraOpenKilometerTotal: convertDataToNum(json['extra_open_kilometer_total']),
      extraChildSeatTotal: convertDataToNum(json['extra_child_seat_total']),
      extraAddonsTotal: convertDataToNum(json['extra_addons_total']),
      finalSubTotal: convertDataToNum(json['final_sub_total']),
      finalTax: convertDataToNum(json['final_tax']),
      finalTotal: convertDataToNum(json['final_total']),
      finalAddonsTotal: convertDataToNum(json['final_addons_total']),
      car: car,
      station: station,
      address: address,
      branch: branch,
      rate: isRated,
      features: features,
      userInfoClass: userInfoClass,
      ino: json['ino'],
    );
  }
}
