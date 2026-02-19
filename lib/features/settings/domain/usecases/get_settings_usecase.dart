import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/setting.dart';
import '../repositories/settings_repository.dart';

class GetSettingsUseCase implements UseCase<List<Setting>, NoParams> {
  final SettingsRepository repository;
  GetSettingsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Setting>>> call(NoParams params) {
    return repository.getSettings();
  }
}
