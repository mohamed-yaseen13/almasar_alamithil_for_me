import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/order_model.dart';

class OrderDataSource {
  Future<Either<DioException, OrderModel>> getUserReservationDetails(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/get_user_reservation_details',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(OrderModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, dynamic>> createOrder(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/create_reservation',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(r.data['data']);
    });
  }

  Future<Either<DioException, List<OrderModel>>> getUserReservations(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/get_user_reservations',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      List<OrderModel> list = [];
      for (var i in r.data['data']) {
        list.add(OrderModel.fromJson(i));
      }
      return Right(list);
    });
  }

  Future<Either<DioException, dynamic>> rateReservation(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/rate_reservation',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(r.data['data']);
    });
  }

  Future<Either<DioException, OrderModel>> extendReservation(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/extend_reservation',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(OrderModel.fromJson(r.data['data']));
    });
  }
}
