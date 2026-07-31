import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/order_entity.dart';

abstract class OrderRepo {
  Future<Either<DioException, OrderEntity>> getUserReservationDetails(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, dynamic>> createOrder(Map<String, dynamic> data);
  Future<Either<DioException, dynamic>> updateReservationStatus(Map<String, dynamic> data);
  Future<Either<DioException, List<OrderEntity>>> getUserReservations(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, dynamic>> rateReservation(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, OrderEntity>> extendReservation(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, bool>> removeReservation(Map<String, dynamic> data,);
  Future<Either<DioException, bool>> applePay(Map<String, dynamic> data,);
}
