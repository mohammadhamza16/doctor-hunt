import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/my_doctor_repository.dart';

class RemoveMyDoctorUseCase implements UseCase<void, RemoveMyDoctorParams> {
  final MyDoctorRepository repository;
  RemoveMyDoctorUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(RemoveMyDoctorParams params) {
    return repository.removeMyDoctor(params.doctorId);
  }
}

class RemoveMyDoctorParams extends Equatable {
  final String doctorId;

  const RemoveMyDoctorParams({required this.doctorId});

  @override
  List<Object> get props => [doctorId];
}
