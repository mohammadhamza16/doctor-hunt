import 'package:dartz/dartz.dart';
import '../entities/patient.dart';
import '../repositories/patient_repository.dart';

class GetPatientDetailsUseCase {
  final PatientRepository repository;
  GetPatientDetailsUseCase(this.repository);

  Future<Either<Failure, Patient>> call(String patientId) {
    return repository.getPatientDetails(patientId);
  }
}
