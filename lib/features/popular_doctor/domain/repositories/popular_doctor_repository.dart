import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/popular_doctor.dart';

abstract class PopularDoctorRepository {
  Future<Either<Failure, List<PopularDoctor>>> getPopularDoctors();
}