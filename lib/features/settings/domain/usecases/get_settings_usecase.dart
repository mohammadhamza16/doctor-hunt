import 'package:dartz/dartz.dart';
import '../entities/setting.dart';
import '../repositories/settings_repository.dart';

class GetSettingsUseCase {
  final SettingsRepository repository;
  GetSettingsUseCase(this.repository);

  Future<Either<Failure, List<Setting>>> call() {
    return repository.getSettings();
  }
}
