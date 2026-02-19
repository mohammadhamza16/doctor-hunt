import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/appointment.dart';
import '../repositories/appointment_repository.dart';

class GetAppointmentsUseCase
    implements UseCase<List<Appointment>, GetAppointmentsParams> {
  final AppointmentRepository repository;
  GetAppointmentsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Appointment>>> call(
    GetAppointmentsParams params,
  ) {
    return repository.getAppointments(params.userId);
  }
}

class GetAppointmentsParams extends Equatable {
  final String userId;

  const GetAppointmentsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
