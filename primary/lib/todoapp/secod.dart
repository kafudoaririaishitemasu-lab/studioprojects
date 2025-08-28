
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
       primarySwatch: Colors.red,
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
      // body: Container(
      //   height: double.infinity,
      //     width: double.infinity,
      //     child: Image.asset("assets/image/bmwwhit.jpg",fit: BoxFit.fill,)),
      body: Column(
        children: [
          Text('A',style: TextStyle(fontSize: 20),),
          Text('B',style: TextStyle(fontSize: 20),),
          Text('C',style: TextStyle(fontSize: 20),),
          Text('D',style: TextStyle(fontSize: 20),),
        ],
      ),
    );
  }
}