import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/select_time.dart';
import '../domain/repositories/select_time_repository.dart';

class SelectTimeRepositoryImpl implements SelectTimeRepository {
  final Dio dio;
  SelectTimeRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<SelectTime>>> getAvailableTimes(
    String doctorId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/available_times',
        queryParameters: {'doctorId': doctorId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final times = (response.data as List)
            .map(
              (json) => SelectTime(
                id: json['id'] ?? '',
                time: DateTime.tryParse(json['time'] ?? '') ?? DateTime.now(),
              ),
            )
            .toList();
        return Right(times);
      } else {
        return Left(ServerFailure('No available times found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
