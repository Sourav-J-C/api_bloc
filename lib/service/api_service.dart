import 'dart:convert';

import 'package:api_bloc/data/model/todo_response.dart';
import 'package:http/http.dart' as http;

class Apisevice {
  String baseurl = "https://dummyjson.com/todos";

  Future<List<Todo>?> getdata() async {
    final responce = await http.get(Uri.parse(baseurl));
    if (responce.statusCode >= 200 && responce.statusCode <= 300) {
      var jason = jsonDecode(responce.body);
      var res = TodoResModel.fromJson(jason);
      return res.todos;
    }
  }
}
