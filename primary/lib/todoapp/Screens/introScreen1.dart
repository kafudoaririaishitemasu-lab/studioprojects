import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class IntroScreen1 extends StatelessWidget {
  const IntroScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/image/ayush.jpg'),
          Text('Hii'),
          Text('hola  hola  hola  hola  hola  hola  hola  hola  hola  hola  hola  hola  ',
          style: TextStyle(
            color: Colors.black.withOpacity(0.6),
            fontWeight: FontWeight.w200,
          ),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
