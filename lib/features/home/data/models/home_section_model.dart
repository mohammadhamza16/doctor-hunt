import '../../domain/entities/home_section.dart';

class HomeSectionModel extends HomeSection {
  HomeSectionModel({required String title, required String description})
    : super(title: title, description: description);

  factory HomeSectionModel.fromJson(Map<String, dynamic> json) {
    return HomeSectionModel(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'description': description};
  }
}
