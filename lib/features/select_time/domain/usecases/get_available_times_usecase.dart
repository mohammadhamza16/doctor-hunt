import 'package:dartz/dartz.dart';
import '../entities/select_time.dart';
import '../repositories/select_time_repository.dart';

class GetAvailableTimesUseCase {
  final SelectTimeRepository repository;
  GetAvailableTimesUseCase(this.repository);

  Future<Either<Failure, List<SelectTime>>> call(String doctorId) {
    return repository.getAvailableTimes(doctorId);
  }
}
