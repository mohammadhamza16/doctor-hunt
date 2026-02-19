import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/favorite_doctor.dart';
import '../domain/repositories/favorite_doctor_repository.dart';

class FavoriteDoctorRepositoryImpl implements FavoriteDoctorRepository {
  final Dio dio;
  FavoriteDoctorRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<FavoriteDoctor>>> getFavoriteDoctors(
    String userId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/favorites',
        queryParameters: {'userId': userId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final doctors = (response.data as List)
            .map(
              (json) => FavoriteDoctor(
                id: json['id'] ?? '',
                name: json['name'] ?? '',
                specialization: json['specialization'] ?? '',
              ),
            )
            .toList();
        return Right(doctors);
      } else {
        return Left(ServerFailure('No favorite doctors found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> removeFavoriteDoctor(String doctorId) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
