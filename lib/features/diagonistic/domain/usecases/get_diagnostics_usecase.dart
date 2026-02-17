import 'package:dartz/dartz.dart';
import '../entities/diagnostic.dart';
import '../repositories/diagnostic_repository.dart';

class GetDiagnosticsUseCase {
  final DiagnosticRepository repository;
  GetDiagnosticsUseCase(this.repository);

  Future<Either<Failure, List<Diagnostic>>> call(String userId) {
    return repository.getDiagnostics(userId);
  }
}
