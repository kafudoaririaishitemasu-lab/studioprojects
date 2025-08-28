
import 'package:flutter/material.dart';

void main(){
  runApp(flutterApp());
}
class flutterApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutter app",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: Dashboard(),
    );

  }

}
class Dashboard extends StatelessWidget{
  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard",style: TextStyle(fontSize: 50,fontStyle: FontStyle.italic,fontWeight: FontWeight.bold),),
      ),
      // body: Center(
      //   child:Container(
      //     width: 200,
      //     height: 200,3
      //     color: Colors.black,
      //     child: Text('Welcome to coding age',
      //       style: TextStyle(
      //         backgroundColor: Colors.greenAccent,
      //           fontSize: 25,fontWeight: FontWeight.w700),),
      //   ),
      // )
    body: Center(
      child: ElevatedButton(
        child: Text('Click here'),
        onPressed: (){
          print("Text button pressed");
        },
        onLongPress: (){
          print("Long press");
        },
      ),
    ),
    );
  }
}