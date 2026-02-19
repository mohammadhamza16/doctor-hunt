import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/popular_doctor.dart';
import '../repositories/popular_doctor_repository.dart';

class GetPopularDoctorsUseCase
    implements UseCase<List<PopularDoctor>, NoParams> {
  final PopularDoctorRepository repository;
  GetPopularDoctorsUseCase(this.repository);

  @override
  Future<Either<Failure, List<PopularDoctor>>> call(NoParams params) {
    return repository.getPopularDoctors();
  }
}
