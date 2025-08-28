import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:untitled/todo.dart';
import 'package:untitled/todo_item.dart';

import 'colors.dart';

class HomePage extends StatefulWidget{
  HomePage({Key? key}) : super(key : key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final todoList = ToDo.todoList();
  List<ToDo> _foundToDo = [];
  final _todoController = TextEditingController();

  @override
  void initState() {
    _foundToDo = todoList;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: tdBGColor,
       appBar: _buildAppbar(),
      drawer: Drawer(
        child: ListView(
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: Text("Ayush Verma"),
              accountEmail: Text("gdadvertising2020@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/image/ayush.jpg'),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home), title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings), title: Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.contacts),
              title: Text("Contact Us"),
              onTap: () {
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
            child: Column(
              children: [
                searchBox(),
                Expanded(
                  child: ListView(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 50,bottom: 20),
                        child: Text(
                          'All ToDos',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      for(ToDo todo in _foundToDo)
                      ToDoItem(todo: todo,
                      onTodoChanged: _handleToChangeTodo,
                        onDeleteTodo: _handleToDeleteTodo,
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 25),
                        child: Text(
                          '',
                        ),
                      )
                    ],
                  ),

                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                    child: Container(
                      margin: EdgeInsets.only(
                          bottom: 20,
                          right: 20,
                          left: 20,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: const [BoxShadow(
                          color: Colors.grey,
                          offset: Offset(0.0, 0.0),
                          blurRadius: 10.0,
                          spreadRadius: 0.0,
                        ),],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextField(
                        controller: _todoController,
                        decoration: InputDecoration(
                          hintText: 'Add a new ToDo',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                ),
                Container(
                  margin: EdgeInsets.only(
                    bottom: 20,
                    right: 20,
                  ),
                  child: ElevatedButton(
                    child: Text(
                      '+',
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.white,
                    ),),
                    onPressed: (){
                      _addTodo(_todoController.text);
                      WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tdBlue,
                      elevation: 10,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  void _handleToChangeTodo(ToDo todo){
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  void _handleToDeleteTodo(String id){
    setState(() {
      todoList.removeWhere((item) => item.id == id);
    });
  }

  void _addTodo(String toDo){
    setState(() {
      toDo = toDo.trim();
      if(toDo.isNotEmpty ){
        todoList.add(
          ToDo(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              toDoText: toDo
          ),
        );
      }
    });
    _todoController.clear();
  }

  void _findToDo(String entereToDO){
    List<ToDo> results = [];
    if(entereToDO.isEmpty){
      results = todoList;
    }else{
      results = todoList
          .where((item) => item.toDoText!
          .toLowerCase()
          .contains(entereToDO.toLowerCase()))
          .toList();
    }

    setState(() {
      _foundToDo = results;
    });
  }

Widget searchBox(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20)
      ),
      child: TextField(
        onChanged: (value) => _findToDo(value),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.all(0),
          prefixIcon: Icon(
            Icons.search,
            color: tdBlack,
            size: 20,),
          prefixIconConstraints: BoxConstraints(
              maxHeight: 20,minWidth: 25
          ),
          border: InputBorder.none,
          hintText: 'Search here..',
          hintStyle: TextStyle(color: tdGrey),
        ),
      ),
    );
}
 // Search box
  AppBar _buildAppbar() {
    return AppBar(
      backgroundColor: tdBGColor,
      title: Text('Todo App'),
    );
  }
}