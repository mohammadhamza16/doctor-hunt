import 'package:dartz/dartz.dart';
import '../repositories/appointment_repository.dart';

class CancelAppointment {
  final AppointmentRepository repository;
  CancelAppointment(this.repository);

  Future<Either<Failure, void>> call(String appointmentId) {
    return repository.cancelAppointment(appointmentId);
  }
}
