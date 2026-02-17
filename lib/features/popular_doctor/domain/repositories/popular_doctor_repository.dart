import 'package:dartz/dartz.dart';
import '../entities/popular_doctor.dart';

abstract class PopularDoctorRepository {
  Future<Either<Failure, List<PopularDoctor>>> getPopularDoctors();
}

abstract class Failure {}
