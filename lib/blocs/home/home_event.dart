import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadTasks extends HomeEvent {}

class AddTask extends HomeEvent {
  final String title;

  const AddTask(this.title);

  @override
  List<Object> get props => [title];
}

class ToggleTaskCompletion extends HomeEvent {
  final String taskId;
  final bool isCompleted;

  const ToggleTaskCompletion(this.taskId, this.isCompleted);

  @override
  List<Object> get props => [taskId, isCompleted];
}

class DeleteTask extends HomeEvent {
  final String taskId;

  const DeleteTask(this.taskId);

  @override
  List<Object> get props => [taskId];
}