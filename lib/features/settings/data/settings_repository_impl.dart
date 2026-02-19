import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/setting.dart';
import '../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final Dio dio;
  SettingsRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<Setting>>> getSettings() async {
    try {
      final response = await dio.get('https://api.example.com/settings');
      if (response.statusCode == 200 && response.data is List) {
        final settings = (response.data as List)
            .map(
              (json) =>
                  Setting(key: json['key'] ?? '', value: json['value'] ?? ''),
            )
            .toList();
        return Right(settings);
      } else {
        return Left(ServerFailure('No settings found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> updateSetting(String key, String value) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
