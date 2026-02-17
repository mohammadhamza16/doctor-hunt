import 'package:dartz/dartz.dart';
import '../entities/favorite_doctor.dart';

abstract class FavoriteDoctorRepository {
  Future<Either<Failure, List<FavoriteDoctor>>> getFavoriteDoctors(
    String userId,
  );
  Future<Either<Failure, void>> removeFavoriteDoctor(String doctorId);
}

abstract class Failure {}
