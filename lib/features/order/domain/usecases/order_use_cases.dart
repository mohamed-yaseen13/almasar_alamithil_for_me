import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/order_entity.dart';
import '../repositories/order_repo.dart';

class OrderUseCases {
  OrderRepo repo;

  OrderUseCases(this.repo);

  Future<Either<DioException, OrderEntity>> getUserReservationDetails(
    Map<String, dynamic> data,
  ) async {
    return repo.getUserReservationDetails(data);
  }

  Future<Either<DioException, dynamic>> createOrder(
    Map<String, dynamic> data,
  ) async {
    return repo.createOrder(data);
  }
  Future<Either<DioException, dynamic>> updateReservationStatus(
    Map<String, dynamic> data,
  ) async {
    return repo.updateReservationStatus(data);
  }

  Future<Either<DioException, List<OrderEntity>>> getUserReservations(
    Map<String, dynamic> data,
  ) async {
    return repo.getUserReservations(data);
  }

  Future<Either<DioException, dynamic>> rateReservation(
    Map<String, dynamic> data,
  ) async {
    return repo.rateReservation(data);
  }

  Future<Either<DioException, OrderEntity>> extendReservation(
    Map<String, dynamic> data,
  ) async {
    return repo.extendReservation(data);
  }
  Future<Either<DioException, bool>> removeReservation(Map<String, dynamic> data,) async {
    return repo.removeReservation(data);
  }

  Future<Either<DioException, bool>> applePay(Map<String, dynamic> data,) async {
    return repo.applePay(data);
  }
}
