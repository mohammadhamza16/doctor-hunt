import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/splash_info.dart';
import '../repositories/splash_repository.dart';

class GetSplashInfoUseCase implements UseCase<SplashInfo, NoParams> {
  final SplashRepository repository;
  GetSplashInfoUseCase(this.repository);

  @override
  Future<Either<Failure, SplashInfo>> call(NoParams params) {
    return repository.getSplashInfo();
  }
}
