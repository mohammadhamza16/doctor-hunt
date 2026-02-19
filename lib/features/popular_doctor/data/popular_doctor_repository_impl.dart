import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/errors/exception_handler.dart';
import '../domain/entities/popular_doctor.dart';
import '../domain/repositories/popular_doctor_repository.dart';

class PopularDoctorRepositoryImpl implements PopularDoctorRepository {
  final Dio dio;
  PopularDoctorRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<PopularDoctor>>> getPopularDoctors() async {
    try {
      final response = await dio.get('https://api.example.com/popular_doctors');
      if (response.statusCode == 200 && response.data is List) {
        final doctors = (response.data as List)
            .map(
              (json) => PopularDoctor(
                id: json['id'] ?? '',
                name: json['name'] ?? '',
                specialization: json['specialization'] ?? '',
              ),
            )
            .toList();
        return Right(doctors);
      } else {
        return Left(ServerFailure('No popular doctors found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
