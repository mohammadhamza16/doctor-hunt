import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/doctor.dart';
import '../repositories/doctor_repository.dart';

class SearchDoctorsUseCase
    implements UseCase<List<Doctor>, SearchDoctorsParams> {
  final DoctorRepository repository;
  SearchDoctorsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Doctor>>> call(SearchDoctorsParams params) {
    return repository.searchDoctors(params.specialization);
  }
}

class SearchDoctorsParams extends Equatable {
  final String specialization;

  const SearchDoctorsParams({required this.specialization});

  @override
  List<Object> get props => [specialization];
}
