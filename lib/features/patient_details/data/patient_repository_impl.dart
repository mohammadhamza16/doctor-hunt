import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/errors/exception_handler.dart';
import '../domain/entities/patient.dart';
import '../domain/repositories/patient_repository.dart';

class PatientRepositoryImpl implements PatientRepository {
  final Dio dio;
  PatientRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, Patient>> getPatientDetails(String patientId) async {
    try {
      final response = await dio.get(
        'https://api.example.com/patients/$patientId',
      );
      if (response.statusCode == 200 && response.data != null) {
        final patient = Patient(
          id: response.data['id'] ?? '',
          name: response.data['name'] ?? '',
          age: response.data['age'] ?? 0,
        );
        return Right(patient);
      } else {
        return Left(ServerFailure('Patient not found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
