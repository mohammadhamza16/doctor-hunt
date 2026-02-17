import 'package:dartz/dartz.dart';
import '../entities/home_section.dart';
import '../repositories/home_repository.dart';

class GetHomeSectionsUseCase {
  final HomeRepository repository;
  GetHomeSectionsUseCase(this.repository);

  Future<Either<Failure, List<HomeSection>>> call() {
    return repository.getHomeSections();
  }
}
