import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/doctor_details.dart';
import '../domain/repositories/doctor_details_repository.dart';

class DoctorDetailsRepositoryImpl implements DoctorDetailsRepository {
  final Dio dio;
  DoctorDetailsRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, DoctorDetails>> getDoctorDetails(
    String doctorId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/doctor_details/$doctorId',
      );
      if (response.statusCode == 200 && response.data != null) {
        final details = DoctorDetails(
          id: response.data['id'] ?? '',
          name: response.data['name'] ?? '',
          specialization: response.data['specialization'] ?? '',
          bio: response.data['bio'] ?? '',
        );
        return Right(details);
      } else {
        return Left(ServerFailure('Doctor details not found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
