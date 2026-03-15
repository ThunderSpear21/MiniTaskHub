import 'package:equatable/equatable.dart';

class TaskModel extends Equatable {
  final String? id;
  final String userId;
  final String title;
  final bool isCompleted;
  final DateTime? createdAt;

  const TaskModel({
    this.id,
    required this.userId,
    required this.title,
    this.isCompleted = false,
    this.createdAt,
  });

  TaskModel copyWith({
    String? id,
    String? userId,
    String? title,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id']?.toString(),
      userId: json['user_id']?.toString() ?? '',
      title: json['title'] as String? ?? 'Untitled Task',
      isCompleted: json['is_completed'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'user_id': userId,
      'title': title,
      'is_completed': isCompleted,
    };
    if (id != null) {
      map['id'] = id;
    }

    return map;
  }

  @override
  List<Object?> get props => [id, userId, title, isCompleted, createdAt];
}
