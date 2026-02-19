import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/help_item.dart';

abstract class HelpRepository {
  Future<Either<Failure, List<HelpItem>>> getHelpItems();
}
