import 'package:dartz/dartz.dart';
import '../entities/favorite_doctor.dart';
import '../repositories/favorite_doctor_repository.dart';

class GetFavoriteDoctorsUseCase {
  final FavoriteDoctorRepository repository;
  GetFavoriteDoctorsUseCase(this.repository);

  Future<Either<Failure, List<FavoriteDoctor>>> call(String userId) {
    return repository.getFavoriteDoctors(userId);
  }
}
