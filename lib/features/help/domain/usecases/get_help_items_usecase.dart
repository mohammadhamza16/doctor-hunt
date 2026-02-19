import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/help_item.dart';
import '../repositories/help_repository.dart';

class GetHelpItemsUseCase implements UseCase<List<HelpItem>, NoParams> {
  final HelpRepository repository;
  GetHelpItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<HelpItem>>> call(NoParams params) {
    return repository.getHelpItems();
  }
}
