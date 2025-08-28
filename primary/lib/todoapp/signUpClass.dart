import 'dart:js_interop';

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
      title: "chotu",
      debugShowCheckedModeBanner: false,
      home: Dashboard(),
    );
  }

}

class Dashboard extends StatelessWidget{
  var emailText = TextEditingController();
  var passText = TextEditingController();
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("DashBoard",
          style: TextStyle(fontSize: 30,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Container(
          width: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: emailText,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                            color: Colors.redAccent,
                          )
                      ),
                      prefixIcon: Icon(
                        Icons.email_outlined,
                      )
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: passText,
                  obscureText: true,
                  obscuringCharacter: '*',
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: Colors.redAccent,
                          width: 2,
                        )
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: Colors.black,
                        )
                    ),
                    disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(
                          color: Colors.redAccent,
                        )
                    ),
                    suffixIcon: Icon(
                    Icons.remove_red_eye,
                    ),

                  ),
                ),
                SizedBox(height: 50,),
                ElevatedButton(
                  onPressed: (){
                  String uEmail = emailText.text;
                  String uPassword = passText.text;
                  print('Email : '+uEmail+'Password : '+uPassword);
                },
                  child: Text('Login'),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}

