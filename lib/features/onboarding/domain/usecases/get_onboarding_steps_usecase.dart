import 'package:dartz/dartz.dart';
import '../entities/onboarding_step.dart';
import '../repositories/onboarding_repository.dart';

class GetOnboardingStepsUseCase {
  final OnboardingRepository repository;
  GetOnboardingStepsUseCase(this.repository);

  Future<Either<Failure, List<OnboardingStep>>> call() {
    return repository.getOnboardingSteps();
  }
}
