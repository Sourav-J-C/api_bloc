part of 'todo_bloc.dart';

class TodoState {
  List<Todo>? todolist;
  TodoState({required this.todolist});
}

final class TodoInitial extends TodoState {
  TodoInitial({required super.todolist});
}
