import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/order_repo.dart';
import '../datasource/order_data_source.dart';
import '../models/order_model.dart';

class OrderRepoImp implements OrderRepo {
  final OrderDataSource dataSource;

  OrderRepoImp(this.dataSource);

  @override
  Future<Either<DioException, OrderModel>> getUserReservationDetails(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getUserReservationDetails(data);
  }

  @override
  Future<Either<DioException, dynamic>> createOrder(
    Map<String, dynamic> data,
  ) async {
    return dataSource.createOrder(data);
  }
  @override
  Future<Either<DioException, dynamic>> updateReservationStatus(
    Map<String, dynamic> data,
  ) async {
    return dataSource.updateReservationStatus(data);
  }

  @override
  Future<Either<DioException, List<OrderModel>>> getUserReservations(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getUserReservations(data);
  }

  @override
  Future<Either<DioException, dynamic>> rateReservation(
    Map<String, dynamic> data,
  ) async {
    return dataSource.rateReservation(data);
  }
  @override
  Future<Either<DioException, bool>> removeReservation(Map<String, dynamic> data,) async {
    return dataSource.removeReservation(data);
  }
  @override
  Future<Either<DioException, bool>> applePay(Map<String, dynamic> data,) async {
    return dataSource.applePay(data);
  }

  @override
  Future<Either<DioException, OrderModel>> extendReservation(
    Map<String, dynamic> data,
  ) async {
    return dataSource.extendReservation(data);
  }
}
