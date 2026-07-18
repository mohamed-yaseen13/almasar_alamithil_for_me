import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class AuthRepo {
  Future<Either<DioException, dynamic>> sendOtpCode(Map<String, dynamic> data);
  Future<Either<DioException, UserEntity>> checkCode(Map<String, dynamic> data);
  Future<Either<DioException, UserEntity>> updateProfile(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, UserEntity>> getProfile();
  Future<Either<DioException, String>> refreshToekn(Map<String, dynamic> data);
  Future<Either<DioException, String>> logout(Map<String, dynamic> data);
  Future<Either<DioException, String>> deleteAccount();
}
