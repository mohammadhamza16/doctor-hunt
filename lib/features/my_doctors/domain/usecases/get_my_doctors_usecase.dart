import 'package:dartz/dartz.dart';
import '../entities/my_doctor.dart';
import '../repositories/my_doctor_repository.dart';

class GetMyDoctorsUseCase {
  final MyDoctorRepository repository;
  GetMyDoctorsUseCase(this.repository);

  Future<Either<Failure, List<MyDoctor>>> call(String userId) {
    return repository.getMyDoctors(userId);
  }
}
