import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/todoapp/signIn.dart';

void main(){
  runApp(MyClass());
}

class MyClass extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'stackClass',
      home: StackImage(),
    );
  }
}
class StackImage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'StackImage',
        ),
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              height: 300,
              width: 300,
              color: Colors.red,
            ),
            Container(
              height: 250,
              width: 250,
              color: Colors.black,
            ),
            Container(
              height: 200,
              width: 200,
              color: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }
}

class StackColorImage extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'StackColorImage'
        ),
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              height: 400,
              width: 400,
            ),
            Container(
              child: Text(
                'Container 1',
              ),
              margin: EdgeInsets.only(left: 50,top: 50),
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                  color: Colors.red,
                  boxShadow:
                  [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 20,
                      spreadRadius: 3,
                    ),
                  ]
              ),
            ),
            Container(
              alignment: Alignment.bottomCenter,
              child: Column(
                children: [
                  Text('Container 1'),
                ],
              ),
              margin: EdgeInsets.only(left: 30,top: 30),
              height: 270,
              width: 270,
              decoration: BoxDecoration(
                  color: Colors.green,
                  boxShadow:
                  [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 20,
                      spreadRadius: 4,
                    ),
                  ]
              ),
            ),
            Container(
              alignment: Alignment.center,
              child: Text(
                'Container 3',
                style: TextStyle(
                fontSize: 21,
                color: Colors.white,
              ),
              ),
              margin: EdgeInsets.only(left: 100,top: 0),
              height: 230,
              width: 230,
              decoration: BoxDecoration(
                color: Colors.blue,
                 boxShadow:
                  [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 20,
                      spreadRadius: 3,
                    ),
                  ]
              ),
            ),
          ],
        ),
      ),
    );
  }
}




















// import 'package:flutter/material.dart';
// import 'package:intro_slider/intro_slider.dart';
//
// class OnboardingScreen extends StatefulWidget {
//   @override
//   _OnboardingScreenState createState() => _OnboardingScreenState();
// }
//
// class _OnboardingScreenState extends State<OnboardingScreen> {
//   List<Slide> slides = [];
//
//   @override
//   void initState() {
//     super.initState();
//     slides.add(
//       Slide(
//         title: 'Welcome to my app!',
//         description: 'This is the first screen',
//         pathImage: 'assets/onboarding1.png',
//       ),
//     );
//     slides.add(
//       Slide(
//         title: 'Features',
//         description: 'This is the second screen',
//         pathImage: 'assets/onboarding2.png',
//       ),
//     );
//     slides.add(
//       Slide(
//         title: 'Get started',
//         description: 'This is the third screen',
//         pathImage: 'assets/onboarding3.png',
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return IntroSlider(
//       slides: slides,
//       onDonePress: () => Navigator.pushReplacementNamed(context, '/home'),
//     );
//   }
// }
//
// class Slide {
//   List<Str>
// }