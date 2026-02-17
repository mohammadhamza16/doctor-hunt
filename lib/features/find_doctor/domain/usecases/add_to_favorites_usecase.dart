import 'package:dartz/dartz.dart';
import '../repositories/doctor_repository.dart';

class AddToFavoritesUseCase {
  final DoctorRepository repository;
  AddToFavoritesUseCase(this.repository);

  Future<Either<Failure, void>> call(String doctorId) {
    return repository.addToFavorites(doctorId);
  }
}
