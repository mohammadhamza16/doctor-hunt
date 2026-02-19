import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/privacy_policy.dart';
import '../domain/repositories/privacy_repository.dart';

class PrivacyRepositoryImpl implements PrivacyRepository {
  final Dio dio;
  PrivacyRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, PrivacyPolicy>> getPrivacyPolicy() async {
    try {
      final response = await dio.get('https://api.example.com/privacy_policy');
      if (response.statusCode == 200 && response.data != null) {
        final policy = PrivacyPolicy(content: response.data['content'] ?? '');
        return Right(policy);
      } else {
        return Left(ServerFailure('No privacy policy found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
