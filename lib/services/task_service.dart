import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:taskhub/models/task_model.dart';

class TaskService {
  final _supabase = Supabase.instance.client;

  Future<List<TaskModel>> fetchTasks() async {
    final response = await _supabase
        .from('tasks')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((task) => TaskModel.fromJson(task)).toList();
  }

  Future<void> addTask(String title) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not logged in');

    final newTask = TaskModel(userId: userId, title: title);
    await _supabase.from('tasks').insert(newTask.toJson());
  }

  Future<void> toggleTaskCompletion(String taskId, bool isCompleted) async {
    await _supabase
        .from('tasks')
        .update({'is_completed': isCompleted})
        .eq('id', taskId);
  }

  Future<void> deleteTask(String taskId) async {
    await _supabase.from('tasks').delete().eq('id', taskId);
  }
}