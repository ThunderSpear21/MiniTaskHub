import 'package:flutter_test/flutter_test.dart';
import 'package:taskhub/models/task_model.dart';

void main() {
  group('TaskModel Serialization Tests', () {
    test('fromJson correctly parses Supabase JSON map', () {
      // 1. Arrange: Create a mock JSON response simulating Supabase
      final Map<String, dynamic> mockJson = {
        'id': 'uuid-1234',
        'user_id': 'user-5678',
        'title': 'Ace the assignment',
        'is_completed': true,
        'created_at': '2026-03-15T12:00:00Z',
      };

      // 2. Act: Convert JSON to TaskModel
      final task = TaskModel.fromJson(mockJson);

      // 3. Assert: Verify the model properties match the JSON
      expect(task.id, 'uuid-1234');
      expect(task.userId, 'user-5678');
      expect(task.title, 'Ace the assignment');
      expect(task.isCompleted, true);
      expect(task.createdAt, isA<DateTime>());
    });

    test('toJson correctly converts TaskModel to Supabase JSON map', () {
      // 1. Arrange: Create a TaskModel
      const task = TaskModel(
        id: 'uuid-1234',
        userId: 'user-5678',
        title: 'Submit assignment',
        isCompleted: false,
      );

      // 2. Act: Convert to JSON
      final json = task.toJson();

      // 3. Assert: Verify the map keys match Supabase snake_case columns
      expect(json['id'], 'uuid-1234');
      expect(json['user_id'], 'user-5678');
      expect(json['title'], 'Submit assignment');
      expect(json['is_completed'], false);
    });
  });
}