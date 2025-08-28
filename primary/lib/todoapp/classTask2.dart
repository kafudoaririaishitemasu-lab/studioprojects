// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:untitled/classTask.dart';
// import 'package:untitled/port.dart';
//
// void main(){
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget{
//   Widget build(BuildContext context){
//     return MaterialApp(
//       title: "Class Task 2",
//       home: Dashboard(),
//     );
//   }
// }
//
// class Dashboard extends StatelessWidget{
//   Widget build(BuildContext context){
//     return Scaffold(
//       body: Center(
//         child: Container(
//           height: 300,
//           width: 600,
//           color: Colors.green,
//
//             child: Column(
//               children: [
//                 Row(
//                 children: [
//                   Text("Strawberrry pavolava"),
//                 ],
//                 ),
//                 Column(
//                   children: [
//                     Text("Lorem ipsum dolor sit amet consectetur adipisicing elit."),
//                     Text( " Placeat omnis sed, vitae nostrum recusandae debitis"),
//                     Text(" mollitia ullam dolore adipisci culpa ex aperiam sit"),
//                     Text(" dolor eum at dolorem blanditiis quia numquam?"),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Text("★ ★ ★ ★ ★     170 reviews"),
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     Row(
//                       children: [
//                         Text("PREP:      COOK:      FEEDS:"),
//                       ],
//                     ),Row(
//                       children: [
//                         Text("25 min     1 hr       4-6 hr"),
//                       ],
//                     )
//
//                   ],
//                 )
//               ],
//             ),
//
//         ),
//       ),
//     );
//   }
// }



// class 18/06/2024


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
      body: Center(
        child: Container(
          height: 300,
          width: 600,
          color: Colors.green,

          child: Column(
            children: [
              Row(
                children: [
                  Text("Strawberrry pavolava"),
                ],
              ),
              Column(
                children: [
                  Text("Lorem ipsum dolor sit amet consectetur adipisicing elit."),
                  Text( " Placeat omnis sed, vitae nostrum recusandae debitis"),
                  Text(" mollitia ullam dolore adipisci culpa ex aperiam sit"),
                  Text(" dolor eum at dolorem blanditiis quia numquam?"),
                ],
              ),
              Row(
                children: [
                  Text("★ ★ ★ ★ ★     170 reviews"),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Text("PREP:      COOK:      FEEDS:"),
                    ],
                  ),Row(
                    children: [
                      Text("25 min     1 hr       4-6 hr"),
                    ],
                  )

                ],
              )
            ],
          ),

        ),
      ),
    );
  }
}