import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/appointment.dart';

abstract class AppointmentRepository {
  Future<Either<Failure, List<Appointment>>> getAppointments(String userId);
  Future<Either<Failure, void>> bookAppointment(Appointment appointment);
  Future<Either<Failure, void>> cancelAppointment(String appointmentId);
}
