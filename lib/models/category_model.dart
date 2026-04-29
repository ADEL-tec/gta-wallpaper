// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategoryModel {
  final String tag;
  final String name;
  final String coverImageUrl;

  CategoryModel({
    required this.tag,
    required this.name,
    required this.coverImageUrl,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tag': tag, 'name': name};
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      name: map['name'] as String,
      tag: map['name'] as String,
      coverImageUrl: map['coverImageUrl'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoryModel.fromJson(String source) =>
      CategoryModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
