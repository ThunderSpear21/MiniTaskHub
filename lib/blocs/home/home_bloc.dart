import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskhub/blocs/home/home_event.dart';
import 'package:taskhub/blocs/home/home_state.dart';
import 'package:taskhub/services/task_service.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final TaskService _taskService;

  HomeBloc(this._taskService) : super(HomeLoading()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<ToggleTaskCompletion>(_onToggleTaskCompletion);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final tasks = await _taskService.fetchTasks();
      emit(HomeLoaded(tasks));
    } catch (e) {
      emit(HomeError('Failed to load tasks: ${e.toString()}'));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<HomeState> emit) async {
    try {
      await _taskService.addTask(event.title);
      add(LoadTasks());
    } catch (e) {
      emit(HomeError('Failed to add task: ${e.toString()}'));
    }
  }

  Future<void> _onToggleTaskCompletion(
    ToggleTaskCompletion event, 
    Emitter<HomeState> emit
  ) async {
    try {
      await _taskService.toggleTaskCompletion(event.taskId, event.isCompleted);
      add(LoadTasks());
    } catch (e) {
      emit(HomeError('Failed to update task: ${e.toString()}'));
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<HomeState> emit) async {
    try {
      await _taskService.deleteTask(event.taskId);
      add(LoadTasks());
    } catch (e) {
      emit(HomeError('Failed to delete task: ${e.toString()}'));
    }
  }
}