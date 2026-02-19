import 'package:dio/dio.dart';

abstract class HomeRemoteDataSource {
  Future<List<Map<String, dynamic>>> getHomeSections();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio dio;
  HomeRemoteDataSourceImpl(this.dio);

  @override
  Future<List<Map<String, dynamic>>> getHomeSections() async {
    try {
      final response = await dio.get('/home/sections');

      if (response.statusCode == 200 && response.data is List) {
        return List<Map<String, dynamic>>.from(
          (response.data as List).map(
            (item) => Map<String, dynamic>.from(item),
          ),
        );
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          type: DioExceptionType.badResponse,
          error: 'Failed to fetch home sections',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
