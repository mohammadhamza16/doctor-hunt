import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/doctor_repository.dart';

class AddToFavoritesUseCase implements UseCase<void, AddToFavoritesParams> {
  final DoctorRepository repository;
  AddToFavoritesUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(AddToFavoritesParams params) {
    return repository.addToFavorites(params.doctorId);
  }
}

class AddToFavoritesParams extends Equatable {
  final String doctorId;

  const AddToFavoritesParams({required this.doctorId});

  @override
  List<Object> get props => [doctorId];
}
