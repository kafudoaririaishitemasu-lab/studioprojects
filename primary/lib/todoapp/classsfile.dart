import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/todoapp/splashscreen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      title: 'YouTube',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dashboard',
        ),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
    );
  }
}