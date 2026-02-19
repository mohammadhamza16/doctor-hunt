import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/home_section.dart';
import '../repositories/home_repository.dart';

class GetHomeSectionsUseCase implements UseCase<List<HomeSection>, NoParams> {
  final HomeRepository repository;
  GetHomeSectionsUseCase(this.repository);

  @override
  Future<Either<Failure, List<HomeSection>>> call(NoParams params) {
    return repository.getHomeSections();
  }
}
