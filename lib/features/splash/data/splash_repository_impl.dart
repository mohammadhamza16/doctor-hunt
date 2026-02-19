import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/splash_info.dart';
import '../domain/repositories/splash_repository.dart';

class SplashRepositoryImpl implements SplashRepository {
  final Dio dio;
  SplashRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, SplashInfo>> getSplashInfo() async {
    try {
      final response = await dio.get('https://api.example.com/splash_info');
      if (response.statusCode == 200 && response.data != null) {
        final info = SplashInfo(message: response.data['message'] ?? '');
        return Right(info);
      } else {
        return Left(ServerFailure('No splash info found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
