import 'package:dartz/dartz.dart';
import '../repositories/settings_repository.dart';

class UpdateSettingUseCase {
  final SettingsRepository repository;
  UpdateSettingUseCase(this.repository);

  Future<Either<Failure, void>> call(String key, String value) {
    return repository.updateSetting(key, value);
  }
}
