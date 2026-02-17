import 'package:dartz/dartz.dart';
import '../entities/setting.dart';

abstract class SettingsRepository {
  Future<Either<Failure, List<Setting>>> getSettings();
  Future<Either<Failure, void>> updateSetting(String key, String value);
}

abstract class Failure {}
