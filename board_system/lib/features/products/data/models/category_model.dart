import 'package:hive/hive.dart';

part 'category_model.g.dart';

@HiveType(typeId: 0)
class CategoryModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  final DateTime createdAt;

  CategoryModel({
    required this.id,
    required this.name,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  CategoryModel copyWith({String? name}) {
    return CategoryModel(
      id: id,
      name: name ?? this.name,
      createdAt: createdAt,
    );
  }
}
