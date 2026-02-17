import 'package:dartz/dartz.dart';
import '../entities/splash_info.dart';
import '../repositories/splash_repository.dart';

class GetSplashInfoUseCase {
  final SplashRepository repository;
  GetSplashInfoUseCase(this.repository);

  Future<Either<Failure, SplashInfo>> call() {
    return repository.getSplashInfo();
  }
}
