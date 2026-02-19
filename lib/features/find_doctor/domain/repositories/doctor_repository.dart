import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/doctor.dart';

abstract class DoctorRepository {
  Future<Either<Failure, List<Doctor>>> searchDoctors(String specialization);
  Future<Either<Failure, Doctor>> getDoctorDetails(String doctorId);
  Future<Either<Failure, void>> addToFavorites(String doctorId);
}