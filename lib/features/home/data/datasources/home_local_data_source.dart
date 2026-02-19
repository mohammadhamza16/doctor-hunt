import 'package:hive/hive.dart';

abstract class HomeLocalDataSource {
  Future<void> cacheHomeSections(List<Map<String, dynamic>> sections);
  Future<List<Map<String, dynamic>>?> getCachedHomeSections();
  Future<void> clearCache();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final Box box;
  static const String _homeSectionsKey = 'cached_home_sections';

  HomeLocalDataSourceImpl(this.box);

  @override
  Future<void> cacheHomeSections(List<Map<String, dynamic>> sections) async {
    await box.put(_homeSectionsKey, sections);
  }

  @override
  Future<List<Map<String, dynamic>>?> getCachedHomeSections() async {
    final cached = box.get(_homeSectionsKey);
    if (cached != null && cached is List) {
      return List<Map<String, dynamic>>.from(
        cached.map((item) => Map<String, dynamic>.from(item)),
      );
    }
    return null;
  }

  @override
  Future<void> clearCache() async {
    await box.delete(_homeSectionsKey);
  }
}
