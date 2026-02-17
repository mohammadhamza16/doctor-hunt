import 'package:dartz/dartz.dart';
import '../entities/doctor.dart';
import '../repositories/doctor_repository.dart';

class SearchDoctorsUseCase {
  final DoctorRepository repository;
  SearchDoctorsUseCase(this.repository);

  Future<Either<Failure, List<Doctor>>> call(String specialization) {
    return repository.searchDoctors(specialization);
  }
}
