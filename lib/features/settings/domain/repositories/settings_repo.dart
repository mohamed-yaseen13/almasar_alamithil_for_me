import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/settings_entity.dart';

abstract class SettingsRepo {
  Future<Either<DioException, SettingsEntity>> getSettings();
}
