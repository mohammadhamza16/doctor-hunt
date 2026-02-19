import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/doctor.dart';
import '../domain/repositories/doctor_repository.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final Dio dio;
  DoctorRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<Doctor>>> searchDoctors(
    String specialization,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/doctors',
        queryParameters: {'specialization': specialization},
      );
      if (response.statusCode == 200 && response.data is List) {
        final doctors = (response.data as List)
            .map(
              (json) => Doctor(
                id: json['id'] ?? '',
                name: json['name'] ?? '',
                specialization: json['specialization'] ?? '',
                rating: (json['rating'] ?? 0).toDouble(),
                availableSlots: List<String>.from(json['availableSlots'] ?? []),
              ),
            )
            .toList();
        return Right(doctors);
      } else {
        return Left(ServerFailure('No doctors found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, Doctor>> getDoctorDetails(String doctorId) async {
    try {
      final response = await dio.get(
        'https://api.example.com/doctors/$doctorId',
      );
      if (response.statusCode == 200 && response.data != null) {
        final doctor = Doctor(
          id: response.data['id'] ?? '',
          name: response.data['name'] ?? '',
          specialization: response.data['specialization'] ?? '',
          rating: (response.data['rating'] ?? 0).toDouble(),
          availableSlots: List<String>.from(
            response.data['availableSlots'] ?? [],
          ),
        );
        return Right(doctor);
      } else {
        return Left(ServerFailure('Doctor not found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> addToFavorites(String doctorId) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
