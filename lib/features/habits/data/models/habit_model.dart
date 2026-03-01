// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class HabitModel {
  final String id;
  final String title;
  final DateTime createdAt;
  const HabitModel({
    required this.id,
    required this.title,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'] as String,
      title: map['title'] as String,
      createdAt: DateTime.parse(map["created_at"]),
    );
  }

  String toJson() => json.encode(toMap());

  factory HabitModel.fromJson(String source) =>
      HabitModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
