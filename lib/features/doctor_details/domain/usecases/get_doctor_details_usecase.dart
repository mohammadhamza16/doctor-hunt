import 'package:dartz/dartz.dart';
import '../entities/doctor_details.dart';
import '../repositories/doctor_details_repository.dart';

class GetDoctorDetailsUseCase {
  final DoctorDetailsRepository repository;
  GetDoctorDetailsUseCase(this.repository);

  Future<Either<Failure, DoctorDetails>> call(String doctorId) {
    return repository.getDoctorDetails(doctorId);
  }
}
