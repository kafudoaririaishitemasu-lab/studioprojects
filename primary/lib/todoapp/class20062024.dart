import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(flutterApp());
}

class flutterApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FlutterApp",
      debugShowCheckedModeBanner: false,
      home: Dashboard(),
    );
  }

}

class Dashboard extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    var arrNames =['Gaurav','ujjwal','Kriti','anshal','Ayush','manjit',];
    var arrNames2 = ['A strong man', 'A average', 'A Shoter than Dora', 'The Dark man', 'A childish', 'A psycho coder'];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("ListTile guide",
          style: TextStyle(fontSize: 30,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: Row(
        children: [
          Container(
            height: 100,
            width: 50,
            color: Colors.blueAccent,
          )
        ],
      ),
    );
  }
}

