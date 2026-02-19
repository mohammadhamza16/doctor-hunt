import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/select_time.dart';
import '../repositories/select_time_repository.dart';

class GetAvailableTimesUseCase
    implements UseCase<List<SelectTime>, GetAvailableTimesParams> {
  final SelectTimeRepository repository;
  GetAvailableTimesUseCase(this.repository);

  @override
  Future<Either<Failure, List<SelectTime>>> call(
    GetAvailableTimesParams params,
  ) {
    return repository.getAvailableTimes(params.doctorId);
  }
}

class GetAvailableTimesParams extends Equatable {
  final String doctorId;

  const GetAvailableTimesParams({required this.doctorId});

  @override
  List<Object> get props => [doctorId];
}
