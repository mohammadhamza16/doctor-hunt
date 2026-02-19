import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/doctor_details.dart';
import '../repositories/doctor_details_repository.dart';

class GetDoctorDetailsUseCase
    implements UseCase<DoctorDetails, GetDoctorDetailsParams> {
  final DoctorDetailsRepository repository;
  GetDoctorDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, DoctorDetails>> call(GetDoctorDetailsParams params) {
    return repository.getDoctorDetails(params.doctorId);
  }
}

class GetDoctorDetailsParams extends Equatable {
  final String doctorId;

  const GetDoctorDetailsParams({required this.doctorId});

  @override
  List<Object> get props => [doctorId];
}
