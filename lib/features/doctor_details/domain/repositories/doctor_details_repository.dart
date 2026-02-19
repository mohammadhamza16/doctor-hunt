import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/doctor_details.dart';

abstract class DoctorDetailsRepository {
  Future<Either<Failure, DoctorDetails>> getDoctorDetails(String doctorId);
}
