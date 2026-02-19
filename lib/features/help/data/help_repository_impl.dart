import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/errors/exception_handler.dart';
import '../domain/entities/help_item.dart';
import '../domain/repositories/help_repository.dart';

class HelpRepositoryImpl implements HelpRepository {
  final Dio dio;
  HelpRepositoryImpl(this.dio);

  @override
  Future<Either<Failure, List<HelpItem>>> getHelpItems() async {
    try {
      final response = await dio.get('https://api.example.com/help_items');
      if (response.statusCode == 200 && response.data is List) {
        final items = (response.data as List)
            .map(
              (json) => HelpItem(
                question: json['question'] ?? '',
                answer: json['answer'] ?? '',
              ),
            )
            .toList();
        return Right(items);
      } else {
        return Left(ServerFailure('No help items found'));
      }
    } catch (e) {
      return Left(ExceptionHandler.handle(e));
    }
  }
}
