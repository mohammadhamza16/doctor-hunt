import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class BookAppointmentUseCase implements UseCase<void, BookAppointmentParams> {
  final AppointmentRepository repository;
  BookAppointmentUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(BookAppointmentParams params) {
    return repository.bookAppointment(params.appointment);
  }
}

class BookAppointmentParams extends Equatable {
  final Appointment appointment;

  const BookAppointmentParams({required this.appointment});

  @override
  List<Object> get props => [appointment];
}
