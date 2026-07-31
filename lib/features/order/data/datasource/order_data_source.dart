import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../../../auth/presentation/providers/login/login_provider.dart';
import '../models/order_model.dart';

class OrderDataSource {
  Future<Either<DioException, OrderModel>> getUserReservationDetails(
      Map<String, dynamic> data,
      ) async {
    String url = 'user/get_user_reservation_details';
    if(!LoginProvider.isUserType){
      url = 'driver/get_driver_reservation_details';
    }
    var response = await ApiHandel.getInstance.post(
      url,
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
  Future<Either<DioException, dynamic>> updateReservationStatus(
      Map<String, dynamic> data,
      ) async {
    var response = await ApiHandel.getInstance.post(
      'driver/update_reservation_status',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(true);
    });
  }

  Future<Either<DioException, List<OrderModel>>> getUserReservations(
      Map<String, dynamic> data,
      ) async {
    String url = 'user/get_user_reservations';
    if(!LoginProvider.isUserType){
      url = 'driver/get_driver_reservations';
    }
    var response = await ApiHandel.getInstance.post(
      url,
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
  Future<Either<DioException, bool>> removeReservation(Map<String, dynamic> data,) async {
    var response = await ApiHandel.getInstance.post('user/rremove_reservation', data,);
    return response.fold((l) => Left(l), (r) {
      return Right(true);
    });
  }
  Future<Either<DioException, bool>> applePay(Map<String, dynamic> data,) async {
    var response = await ApiHandel.getInstance.post('user/apple_pay', data,);
    return response.fold((l) => Left(l), (r) {
      return Right(true);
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
