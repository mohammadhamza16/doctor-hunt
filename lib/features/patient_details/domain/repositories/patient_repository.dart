import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/patient.dart';

abstract class PatientRepository {
  Future<Either<Failure, Patient>> getPatientDetails(String patientId);
}