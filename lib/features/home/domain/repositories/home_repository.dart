import 'package:dartz/dartz.dart';
import '../entities/home_section.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeSection>>> getHomeSections();
}

abstract class Failure {}
