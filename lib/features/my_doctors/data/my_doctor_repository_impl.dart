import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/my_doctor.dart';
import '../domain/repositories/my_doctor_repository.dart';

class MyDoctorRepositoryImpl implements MyDoctorRepository {
  final Dio dio;
  MyDoctorRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<MyDoctor>>> getMyDoctors(String userId) async {
    try {
      final response = await dio.get(
        'https://api.example.com/my_doctors',
        queryParameters: {'userId': userId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final doctors = (response.data as List)
            .map(
              (json) => MyDoctor(
                id: json['id'] ?? '',
                name: json['name'] ?? '',
                specialization: json['specialization'] ?? '',
              ),
            )
            .toList();
        return Right(doctors);
      } else {
        return Left(ServerFailure('No my doctors found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> removeMyDoctor(String doctorId) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
