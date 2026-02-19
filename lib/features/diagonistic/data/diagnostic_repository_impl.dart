import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/diagnostic.dart';
import '../domain/repositories/diagnostic_repository.dart';

class DiagnosticRepositoryImpl implements DiagnosticRepository {
  final Dio dio;
  DiagnosticRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<Diagnostic>>> getDiagnostics(
    String userId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/diagnostics',
        queryParameters: {'userId': userId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final diagnostics = (response.data as List)
            .map(
              (json) => Diagnostic(
                id: json['id'] ?? '',
                name: json['name'] ?? '',
                result: json['result'] ?? '',
              ),
            )
            .toList();
        return Right(diagnostics);
      } else {
        return Left(ServerFailure('No diagnostics found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
