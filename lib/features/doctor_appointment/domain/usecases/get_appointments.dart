import 'package:dartz/dartz.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class GetAppointments {
  final AppointmentRepository repository;
  GetAppointments(this.repository);

  Future<Either<Failure, List<Appointment>>> call(String userId) {
    return repository.getAppointments(userId);
  }
}
