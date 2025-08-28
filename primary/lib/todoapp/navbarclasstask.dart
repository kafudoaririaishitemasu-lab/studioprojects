import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'YouTube',
      home: BottomNavigation(),
    );
  }
}

class BottomNavigation extends StatefulWidget {
  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _Current = 0;
  final tabs = [
    // Home Icon's Page
    Container(
      color: Colors.redAccent,
      child: SingleChildScrollView(
        child: Column(
          children: [

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.greenAccent,
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.blueAccent,
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.greenAccent,
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.blueAccent,
                  ),
                  Container(
                    height: 100,
                    width: 100,
                    color: Colors.greenAccent,
                  ),
                ],
              ),
            ),
            
            
            Container(
              height: 200,
              color: Colors.pinkAccent,
              child: Center(child: Text('Home'),),
            ),
            Container(
              height: 200,
              color: Colors.black45,
              child: Center(child: Text('Home'),),
            ),
            Container(
              height: 200,
              color: Colors.pinkAccent,
              child: Center(child: Text('Home'),),
            ),
            Container(
              height: 200,
              color: Colors.black45,
              child: Center(child: Text('Home'),),
            ),
          ],
        ),
      ),
    ),

    Center(
      child: Container(
        color: Colors.greenAccent,
        child: Center(child: Text('Search')),
      ),
    ),
    Center(
      child: Container(
        color: Colors.blueAccent,
        child: Center(child: Text('Profile')),
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage('assets/image/ayush.jpg'),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 13),
              child: Text("Ayush's"),
            ),
          ],
        ),
      ),
      body: tabs[_Current],
      bottomNavigationBar: _bottomNavigationBuilder(),
    );
  }

  //SearchBox Builder Method
  Widget searchBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: TextField(
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.all(0),
          prefixIcon: Icon(
            Icons.search,
            color: Color(0xFF3A3A3A),
            size: 20,
          ),
          prefixIconConstraints: BoxConstraints(maxHeight: 20, minWidth: 25),
          border: InputBorder.none,
          hintText: 'Search here..',
          hintStyle: TextStyle(color: Color(0xFF717171)),
        ),
      ),
    );
  }

  // BottomNavigationBar Builder Method
  BottomNavigationBar _bottomNavigationBuilder() {
    return BottomNavigationBar(
      currentIndex: _Current,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.grey,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_filled),
          label: 'Home',
          backgroundColor: Colors.redAccent,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
          backgroundColor: Colors.redAccent,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
          backgroundColor: Colors.redAccent,
        ),
      ],
      onTap: (index) {
        setState(() {
          _Current = index;
        });
      },
    );
  }
}
