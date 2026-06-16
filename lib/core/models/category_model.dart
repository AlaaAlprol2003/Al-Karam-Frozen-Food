import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';

class CategoryModel {
  String id;
  String name;
  String imageUrl;

  CategoryModel({required this.id, required this.name, required this.imageUrl});

  static List<CategoryModel> categories = [
    CategoryModel(id: "C1", name: "لحوم", imageUrl: ImageAssets.meat),
    CategoryModel(
      id: "C2",
      name: "معجنات",
      imageUrl: "assets/images/معجنات.jpg",
    ),
    CategoryModel(
      id: "C3",
      name: "خضروات",
      imageUrl: "assets/images/خضروات.png",
    ),
    CategoryModel(id: "C4", name: "دواجن", imageUrl: "assets/images/دواجن.png"),
    CategoryModel(id: "C5", name: "أسماك", imageUrl: "assets/images/اسماك.png"),
    CategoryModel(
      id: "C6",
      name: "مقبلات",
      imageUrl: "assets/images/بطاطس.png",
    ),
  ];
}
