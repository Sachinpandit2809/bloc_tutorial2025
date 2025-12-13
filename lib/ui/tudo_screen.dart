import 'package:bloc_tutorial/bloc/todo/bloc/todo_bloc.dart';
import 'package:bloc_tutorial/bloc/todo/bloc/todo_event.dart';
import 'package:bloc_tutorial/bloc/todo/bloc/todo_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo Screen")),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state.todoList.isEmpty) {
            return Center(child: Text("NO TODO FOUND"));
          }

          return ListView.builder(
            itemCount: state.todoList.length,
            itemBuilder: (context, index) {
              return ListTile(
                trailing: IconButton(
                  onPressed: () {
                    context.read<TodoBloc>().add(
                      RemoveTodoEvent(task: state.todoList[index]),
                    );
                  },
                  icon: Icon(Icons.delete),
                ),
                title: Text(state.todoList[index].toString()),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          for (int i = 1; i <= 10; i++) {
            context.read<TodoBloc>().add(AddTodoEvent(task: "Task $i"));
          }
        },
      ),
    );
  }
}
