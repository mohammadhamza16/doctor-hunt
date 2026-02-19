import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/onboarding_step.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, List<OnboardingStep>>> getOnboardingSteps();
}
