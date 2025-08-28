import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:untitled/todoapp/class20062024.dart';
import 'package:untitled/todoapp/splashscreen.dart';

void main(){
  runApp(flutterApp());
}

class flutterApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'stckclass',
      home: SplashScreen(),
    );
  }
}

class StackClass extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
      ),
      body: Container(
        width: 300,
        height: 300,
        color: Colors.amberAccent,
        child: Stack(
          children: [
            Container(
              width: 200,
              height: 200,
              color: Colors.greenAccent,
            ),
            Positioned(
              top: 51,
              left: 51,
              child: Container(
                width: 100,
                height: 100,
                color: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}