import 'package:dartz/dartz.dart';
import '../entities/privacy_policy.dart';
import '../repositories/privacy_repository.dart';

class GetPrivacyPolicyUseCase {
  final PrivacyRepository repository;
  GetPrivacyPolicyUseCase(this.repository);

  Future<Either<Failure, PrivacyPolicy>> call() {
    return repository.getPrivacyPolicy();
  }
}
