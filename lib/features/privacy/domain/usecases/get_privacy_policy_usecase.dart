import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/privacy_policy.dart';
import '../repositories/privacy_repository.dart';

class GetPrivacyPolicyUseCase implements UseCase<PrivacyPolicy, NoParams> {
  final PrivacyRepository repository;
  GetPrivacyPolicyUseCase(this.repository);

  @override
  Future<Either<Failure, PrivacyPolicy>> call(NoParams params) {
    return repository.getPrivacyPolicy();
  }
}
