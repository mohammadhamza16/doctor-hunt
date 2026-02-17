import 'package:dartz/dartz.dart';
import '../entities/help_item.dart';

abstract class HelpRepository {
  Future<Either<Failure, List<HelpItem>>> getHelpItems();
}

abstract class Failure {}
