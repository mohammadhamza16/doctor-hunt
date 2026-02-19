import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/medical_record.dart';
import '../domain/repositories/medical_record_repository.dart';

class MedicalRecordRepositoryImpl implements MedicalRecordRepository {
  final Dio dio;
  MedicalRecordRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<MedicalRecord>>> getMedicalRecords(
    String patientId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/medical_records',
        queryParameters: {'patientId': patientId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final records = (response.data as List)
            .map(
              (json) => MedicalRecord(
                id: json['id'] ?? '',
                patientId: json['patientId'] ?? '',
                description: json['description'] ?? '',
              ),
            )
            .toList();
        return Right(records);
      } else {
        return Left(ServerFailure('No medical records found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
