import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ToDoApp extends StatefulWidget {
  const ToDoApp({super.key});

  @override
  State<ToDoApp> createState() => _TodoappState();
}

class _TodoappState extends State<ToDoApp> {
  final TextEditingController _textController = TextEditingController();

  List<TodoItem> todos = [];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _add() {
    String text = _textController.text.toString().trim();
    if (text.isNotEmpty) {
      setState(() {
        todos.add(TodoItem(text: text, isChecked: false));
      });
    }
    _textController.clear();
  }

  void _toggle(int index){
    setState(() {
      todos[index].isChecked = !todos[index].isChecked;
    });
  }

  void _delete(int index){
    setState(() {
      todos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("To-Do App", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: InputDecoration(
                      labelText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    _add();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Add Task"),
                ),
              ],
            ),

            Expanded(
              child:
                  todos.isEmpty
                      ? Center(
                        child: Text(
                          "No Task add yet\n Add new Task for get started",
                          textAlign: TextAlign.center,
                        ),
                      )
                      : ListView.builder(
                        itemCount: todos.length,
                        itemBuilder: (context, index) {
                          final todo = todos[index];
                          return Card(
                            margin: EdgeInsets.all(10),
                            child: ListTile(
                              leading: Checkbox(
                                value: todo.isChecked,
                                onChanged: (_) {_toggle(index);},
                              ),
                              title: Text(
                                todo.text,
                                style: TextStyle(
                                  decoration:
                                      todo.isChecked
                                          ? TextDecoration.lineThrough
                                          : null,
                                  color:
                                      todo.isChecked
                                          ? Colors.grey
                                          : Colors.black,
                                ),
                              ),
                              trailing: IconButton(onPressed: (){
                                _delete(index);
                              },
                                  icon: Icon(Icons.delete),color: Colors.red,),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

class TodoItem {
  String text;
  bool isChecked;

  TodoItem({required this.text, required this.isChecked});
}
