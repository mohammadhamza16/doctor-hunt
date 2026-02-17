import 'package:dartz/dartz.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class BookAppointment {
  final AppointmentRepository repository;
  BookAppointment(this.repository);

  Future<Either<Failure, void>> call(Appointment appointment) {
    return repository.bookAppointment(appointment);
  }
}
