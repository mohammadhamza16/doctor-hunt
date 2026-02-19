import 'package:dartz/dartz.dart';
import 'package:doctor_hunt/core/errors/failures.dart';
import 'package:doctor_hunt/core/errors/exception_handler.dart';
import 'datasources/home_local_data_source.dart';
import 'datasources/home_remote_data_source.dart';
import 'models/home_section_model.dart';
import '../domain/entities/home_section.dart';
import '../domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;
  final HomeLocalDataSource localDataSource;

  HomeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<HomeSection>>> getHomeSections() async {
    try {
      // Try to get from cache first
      final cachedData = await localDataSource.getCachedHomeSections();

      // Fetch from remote
      try {
        final remoteSections = await remoteDataSource.getHomeSections();
        // Cache the new data
        await localDataSource.cacheHomeSections(remoteSections);

        // Convert to entities
        final sections = remoteSections
            .map((json) => HomeSectionModel.fromJson(json))
            .toList();
        return Right(sections);
      } catch (e) {
        // If remote fails but we have cache, use cache
        if (cachedData != null) {
          final sections = cachedData
              .map((json) => HomeSectionModel.fromJson(json))
              .toList();
          return Right(sections);
        }
        // No cache and remote failed
        return Left(ExceptionHandler.handle(e));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
