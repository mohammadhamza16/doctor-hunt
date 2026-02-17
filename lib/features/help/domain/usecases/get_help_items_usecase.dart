import 'package:dartz/dartz.dart';
import '../entities/help_item.dart';
import '../repositories/help_repository.dart';

class GetHelpItemsUseCase {
  final HelpRepository repository;
  GetHelpItemsUseCase(this.repository);

  Future<Either<Failure, List<HelpItem>>> call() {
    return repository.getHelpItems();
  }
}
