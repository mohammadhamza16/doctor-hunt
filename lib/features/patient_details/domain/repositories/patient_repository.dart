import 'package:dartz/dartz.dart';
import '../entities/patient.dart';

abstract class PatientRepository {
  Future<Either<Failure, Patient>> getPatientDetails(String patientId);
}

abstract class Failure {}
