import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main(){
  runApp(FirstScreen());
}
class FirstScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "My New App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text('# C-ager Verma'),
        centerTitle: false,
        actions: <Widget>[
          IconButton(
              icon: const Icon(Icons.menu),
            onPressed: (){

            },
          )
        ],
        backgroundColor: Colors.cyan,
      ),
      body: Container(
        color: Colors.black12,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                          height: 270,
                          width: 395,

                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.asset('assets/image/ayush.jpg')
                          )
                      ),
                    ),
                  ]
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: 100,
                        width: 395,
                        color: Colors.white,
                        child: const Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top:8.0,right: 170),
                              child: Text('Name : Ayush verma',
                                  style: TextStyle(fontSize: 20,fontStyle: FontStyle.italic)
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top:8.0,right: 170),
                              child: Text('Qualification : ',
                                  style: TextStyle()
                              ),
                            ),


                            Text(' : '),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }


}