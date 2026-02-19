import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/diagnostic.dart';
import '../repositories/diagnostic_repository.dart';

class GetDiagnosticsUseCase
    implements UseCase<List<Diagnostic>, GetDiagnosticsParams> {
  final DiagnosticRepository repository;
  GetDiagnosticsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Diagnostic>>> call(GetDiagnosticsParams params) {
    return repository.getDiagnostics(params.userId);
  }
}

class GetDiagnosticsParams extends Equatable {
  final String userId;

  const GetDiagnosticsParams({required this.userId});

  @override
  List<Object> get props => [userId];
}
