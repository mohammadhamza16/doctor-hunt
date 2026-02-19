import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/my_doctor.dart';
import '../repositories/my_doctor_repository.dart';

class GetMyDoctorsUseCase
    implements UseCase<List<MyDoctor>, GetMyDoctorsParams> {
  final MyDoctorRepository repository;
  GetMyDoctorsUseCase(this.repository);

  @override
  Future<Either<Failure, List<MyDoctor>>> call(GetMyDoctorsParams params) {
    return repository.getMyDoctors(params.userId);
  }
}

class GetMyDoctorsParams extends Equatable {
  final String userId;

  const GetMyDoctorsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
