import 'package:dartz/dartz.dart';
import '../repositories/favorite_doctor_repository.dart';

class RemoveFavoriteDoctorUseCase {
  final FavoriteDoctorRepository repository;
  RemoveFavoriteDoctorUseCase(this.repository);

  Future<Either<Failure, void>> call(String doctorId) {
    return repository.removeFavoriteDoctor(doctorId);
  }
}
