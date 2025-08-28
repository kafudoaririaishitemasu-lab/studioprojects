import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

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
      body: Center(
        child: Container(
          color: Colors.blue,
          child:
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(10),
                    height: 30,
                    width: 20,
                    color: Colors.yellow,
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(35),
                    height: 30,
                    width: 20,
                    color: Colors.yellow,
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(35),
                    height: 30,
                    width: 20,
                    color: Colors.yellow,
                  ),
                ),
              ],
            ),
        ),
      ),
    );
  }
}

