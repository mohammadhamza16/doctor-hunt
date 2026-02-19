import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/errors/exception_handler.dart';
import '../domain/entities/appointment.dart';
import '../domain/repositories/appointment_repository.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final Dio dio;
  AppointmentRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<Appointment>>> getAppointments(
    String userId,
  ) async {
    try {
      final response = await dio.get(
        'https://api.example.com/appointments',
        queryParameters: {'userId': userId},
      );
      if (response.statusCode == 200 && response.data is List) {
        final appointments = (response.data as List)
            .map(
              (json) => Appointment(
                id: json['id'] ?? '',
                doctorId: json['doctorId'] ?? '',
                patientId: json['patientId'] ?? '',
                dateTime:
                    DateTime.tryParse(json['dateTime'] ?? '') ?? DateTime.now(),
                status: json['status'] ?? '',
              ),
            )
            .toList();
        return Right(appointments);
      } else {
        return Left(ServerFailure('No appointments found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> bookAppointment(Appointment appointment) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> cancelAppointment(String appointmentId) async {
    try {
      // Example: just return success
      return const Right(null);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
