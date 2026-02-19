import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/select_time.dart';

abstract class SelectTimeRepository {
  Future<Either<Failure, List<SelectTime>>> getAvailableTimes(String doctorId);
}
