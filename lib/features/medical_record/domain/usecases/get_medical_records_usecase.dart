import 'package:dartz/dartz.dart';
import '../entities/medical_record.dart';
import '../repositories/medical_record_repository.dart';

class GetMedicalRecordsUseCase {
  final MedicalRecordRepository repository;
  GetMedicalRecordsUseCase(this.repository);

  Future<Either<Failure, List<MedicalRecord>>> call(String patientId) {
    return repository.getMedicalRecords(patientId);
  }
}
