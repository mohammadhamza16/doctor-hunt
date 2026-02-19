import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/onboarding_step.dart';
import '../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final Dio dio;
  OnboardingRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<OnboardingStep>>> getOnboardingSteps() async {
    try {
      final response = await dio.get(
        'https://api.example.com/onboarding_steps',
      );
      if (response.statusCode == 200 && response.data is List) {
        final steps = (response.data as List)
            .map(
              (json) => OnboardingStep(
                title: json['title'] ?? '',
                description: json['description'] ?? '',
              ),
            )
            .toList();
        return Right(steps);
      } else {
        return Left(ServerFailure('No onboarding steps found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
