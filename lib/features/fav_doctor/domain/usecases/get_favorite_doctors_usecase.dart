import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/favorite_doctor.dart';
import '../repositories/favorite_doctor_repository.dart';

class GetFavoriteDoctorsUseCase
    implements UseCase<List<FavoriteDoctor>, GetFavoriteDoctorsParams> {
  final FavoriteDoctorRepository repository;
  GetFavoriteDoctorsUseCase(this.repository);

  @override
  Future<Either<Failure, List<FavoriteDoctor>>> call(
    GetFavoriteDoctorsParams params,
  ) {
    return repository.getFavoriteDoctors(params.userId);
  }
}

class GetFavoriteDoctorsParams extends Equatable {
  final String userId;

  const GetFavoriteDoctorsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
