import 'package:dio/dio.dart';

abstract class PrivacyRemoteDataSource {
  Future<String> fetchPrivacyPolicy();
}

class PrivacyRemoteDataSourceImpl implements PrivacyRemoteDataSource {
  final Dio dio;
  PrivacyRemoteDataSourceImpl(this.dio);

  @override
  Future<String> fetchPrivacyPolicy() async {
    // TODO: Implement actual API call
    final response = await dio.get('your_privacy_policy_endpoint');
    return response.data.toString();
  }
}
