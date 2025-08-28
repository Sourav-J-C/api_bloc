import 'package:api_bloc/data/model/todo_response.dart';
import 'package:api_bloc/service/api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoInitial(todolist: [])) {
    Apisevice apiservies = Apisevice();
    on<Gettodos>((event, emit) async {
      var getTodos = await apiservies.getdata();
      emit(TodoState(todolist: getTodos));
    });
  }
}
