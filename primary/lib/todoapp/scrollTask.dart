import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled/todoapp/classTask.dart';
import 'package:untitled/todoapp/port.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Class Task 2",
      home: Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget{
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        height: 200,
                        width: 400,
                        color: Colors.greenAccent,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        height: 200,
                        width: 400,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        width: 400,
                        height: 200,
                        color: Colors.greenAccent,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        width: 400,
                        height: 200,
                        color: Colors.black12,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        width: 400,
                        height: 200,
                        color: Colors.green,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                      Container(
                        margin: EdgeInsets.only(right: 11),
                        width: 400,
                        height: 200,
                        color: Colors.blue,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(500),
                            child: Image.asset("assets/image/bmwblack.jpg")),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 11),
                height: 200,
                color: Colors.amber,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 11),
                height: 200,
                color: Colors.blueGrey,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 11),
                height: 200,
                color: Colors.deepOrange,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 11),
                height: 200,
                color: Colors.yellow,
              ),
            ],
          
          ),
        ),
      ),
    );
  }
}