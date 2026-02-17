import 'package:dartz/dartz.dart';
import '../entities/popular_doctor.dart';
import '../repositories/popular_doctor_repository.dart';

class GetPopularDoctorsUseCase {
  final PopularDoctorRepository repository;
  GetPopularDoctorsUseCase(this.repository);

  Future<Either<Failure, List<PopularDoctor>>> call() {
    return repository.getPopularDoctors();
  }
}
