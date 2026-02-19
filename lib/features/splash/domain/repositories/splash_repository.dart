import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/splash_info.dart';

abstract class SplashRepository {
  Future<Either<Failure, SplashInfo>> getSplashInfo();
}