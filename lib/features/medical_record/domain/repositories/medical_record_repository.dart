import 'package:dartz/dartz.dart';
import '../entities/medical_record.dart';

abstract class MedicalRecordRepository {
  Future<Either<Failure, List<MedicalRecord>>> getMedicalRecords(
    String patientId,
  );
}

abstract class Failure {}
