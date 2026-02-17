import 'package:dartz/dartz.dart';
import '../entities/privacy_policy.dart';

abstract class PrivacyRepository {
  Future<Either<Failure, PrivacyPolicy>> getPrivacyPolicy();
}

abstract class Failure {}
