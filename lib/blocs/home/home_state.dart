import 'package:equatable/equatable.dart';
import 'package:taskhub/models/task_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  
  @override
  List<Object> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<TaskModel> tasks;

  const HomeLoaded(this.tasks);

  @override
  List<Object> get props => [tasks];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}