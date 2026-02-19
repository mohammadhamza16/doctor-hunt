import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import '../entities/home_section.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeSection>>> getHomeSections();
}
