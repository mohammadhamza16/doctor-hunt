import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/patient.dart';
import '../repositories/patient_repository.dart';

class GetPatientDetailsUseCase
    implements UseCase<Patient, GetPatientDetailsParams> {
  final PatientRepository repository;
  GetPatientDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, Patient>> call(GetPatientDetailsParams params) {
    return repository.getPatientDetails(params.patientId);
  }
}

class GetPatientDetailsParams extends Equatable {
  final String patientId;

  const GetPatientDetailsParams({required this.patientId});

  @override
  List<Object> get props => [patientId];
}
