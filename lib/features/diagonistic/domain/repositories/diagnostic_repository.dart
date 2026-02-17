import 'package:dartz/dartz.dart';
import '../entities/diagnostic.dart';

abstract class DiagnosticRepository {
  Future<Either<Failure, List<Diagnostic>>> getDiagnostics(String userId);
}

abstract class Failure {}
