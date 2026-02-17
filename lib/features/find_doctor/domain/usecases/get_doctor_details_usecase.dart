import 'package:dartz/dartz.dart';
import '../entities/doctor.dart';
import '../repositories/doctor_repository.dart';

class GetDoctorDetailsUseCase {
  final DoctorRepository repository;
  GetDoctorDetailsUseCase(this.repository);

  Future<Either<Failure, Doctor>> call(String doctorId) {
    return repository.getDoctorDetails(doctorId);
  }
}
