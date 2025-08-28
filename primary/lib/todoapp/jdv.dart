import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/main.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     home: Wef(),
   );
  }

}
class Wef extends StatelessWidget {
  const Wef({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(

        child: Container(
          width: 200,
          height: 200,
          color: Colors.red,
        ),
      )
    );
  }
}
