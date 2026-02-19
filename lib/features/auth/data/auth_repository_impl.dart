import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/user.dart';
import '../domain/repositories/auth_repository.dart';
import 'datasources/auth_remote_data_source.dart';
import 'datasources/auth_local_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      // Cache user data and token
      await localDataSource.cacheUser(userModel);
      if (userModel.token != null) {
        await localDataSource.saveAuthToken(userModel.token!);
      }
      return Right(userModel);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, User>> register(String email, String password) async {
    try {
      final userModel = await remoteDataSource.register(email, password);
      // Cache user data and token
      await localDataSource.cacheUser(userModel);
      if (userModel.token != null) {
        await localDataSource.saveAuthToken(userModel.token!);
      }
      return Right(userModel);
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      await localDataSource.clearCache();
      return const Right(null);
    } catch (e) {
      // Clear local cache even if remote logout fails
      await localDataSource.clearCache();
      return Left(ExceptionHandler.handle(e));
    }
  }
}
