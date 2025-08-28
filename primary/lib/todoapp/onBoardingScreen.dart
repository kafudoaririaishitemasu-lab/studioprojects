import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:untitled/main.dart';
import 'package:untitled/todoapp/Screens/introScreen1.dart';
import 'package:untitled/todoapp/Screens/introScreen2.dart';
import 'package:untitled/todoapp/Screens/introScreen3.dart';

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ayush',
      home: OnBoardingScreen(),
    );
  }
}

class OnBoardingScreen extends StatefulWidget {

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController pageController = PageController();
  String buttonText = "skip";
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            onPageChanged: (index){
              if(index == 2){
                buttonText = "Done";
              }else{
                buttonText = "skip";
              }
            },
            children: [
              IntroScreen1(),
              IntroScreen2(),
              IntroScreen3(),
            ],
          ),
          Container(
            alignment: Alignment(0,0.8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: (){
                    pageController.nextPage(duration: Duration(microseconds: 500)
                        , curve: Curves.easeIn);
                  },
                  child: Text(buttonText),
                ),
                SmoothPageIndicator(
                    controller: pageController, count: 3
                ),
                currentIndex == 2 ?
                    SizedBox(width: 10):
                    GestureDetector(
                      onTap: (){
                        pageController.nextPage(duration: Duration(microseconds: 500)
                            , curve: Curves.easeIn);
                      },
                      child:  Text('Next'),
                    ),
              ],
            ),
          ),
        ],

      ),
    );
  }
}
