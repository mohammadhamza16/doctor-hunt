import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favorite_doctor_repository.dart';

class RemoveFavoriteDoctorUseCase
    implements UseCase<void, RemoveFavoriteDoctorParams> {
  final FavoriteDoctorRepository repository;
  RemoveFavoriteDoctorUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RemoveFavoriteDoctorParams params) {
    return repository.removeFavoriteDoctor(params.doctorId);
  }
}

class RemoveFavoriteDoctorParams extends Equatable {
  final String doctorId;

  const RemoveFavoriteDoctorParams({required this.doctorId});

  @override
  List<Object> get props => [doctorId];
}
