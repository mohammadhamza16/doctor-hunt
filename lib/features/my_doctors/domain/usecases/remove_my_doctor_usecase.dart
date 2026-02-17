import 'package:dartz/dartz.dart';
import '../repositories/my_doctor_repository.dart';

class RemoveMyDoctorUseCase {
  final MyDoctorRepository repository;
  RemoveMyDoctorUseCase(this.repository);

  Future<Either<Failure, void>> call(String doctorId) {
    return repository.removeMyDoctor(doctorId);
  }
}
