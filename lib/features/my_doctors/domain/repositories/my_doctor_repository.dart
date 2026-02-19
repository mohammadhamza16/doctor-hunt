import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import '../entities/my_doctor.dart';

abstract class MyDoctorRepository {
  Future<Either<Failure, List<MyDoctor>>> getMyDoctors(String userId);
  Future<Either<Failure, void>> removeMyDoctor(String doctorId);
}