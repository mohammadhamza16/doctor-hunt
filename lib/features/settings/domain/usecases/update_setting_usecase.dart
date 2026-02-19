import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/settings_repository.dart';

class UpdateSettingUseCase implements UseCase<void, UpdateSettingParams> {
  final SettingsRepository repository;
  UpdateSettingUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateSettingParams params) {
    return repository.updateSetting(params.key, params.value);
  }
}

class UpdateSettingParams extends Equatable {
  final String key;
  final String value;

  const UpdateSettingParams({required this.key, required this.value});

  @override
  List<Object> get props => [key, value];
}
