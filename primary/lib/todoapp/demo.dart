import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Class task',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          SizedBox(height: 20),
          //First Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // first Container
              Container(
                height: 130,
                width: 390,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.blueAccent,
                    ),
                  ]
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 100,
                      width: 150,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Total Views',
                            style: TextStyle(
                              color: Colors.blueAccent,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                              '265K',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      )
                    ),
                    Container(
                      margin: EdgeInsets.only(right: 15),
                      height: 85,
                      width: 85,
                      child: Icon(
                        Icons.show_chart,
                        size: 54,
                        color: Colors.white,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(31),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          // Second Row
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // First Container General Settings
                Container(
                  height: 190,
                  width: 170,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 7,
                          color: Colors.blueAccent,
                        )
                      ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        child: Icon(
                          Icons.settings_applications,
                          color: Colors.white,
                          size: 45,
                        ),
                        height: 85,
                        width: 85,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                          'General',
                        style: TextStyle(
                          fontSize: 31,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                          'Images, Videos',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                // Second Container Notification
                Container(
                  height: 190,
                  width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8,
                        color: Colors.blueAccent,
                      )
                    ]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        child: Icon(
                          Icons.notifications,
                          color: Colors.white,
                          size: 40,
                          weight: 80,
                        ),
                        height: 85,
                        width: 85,
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                          'Notification',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Padding(
                        padding:EdgeInsets.only(right: 120),
                        child: Text(
                            'All',
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ],
                  ),

                )
              ],
            ),
          // Third Row Container
          Container(
            height: 280,
            width: 390,
            color: Colors.redAccent,
            child: Column(
              children: [
                Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // first Container
                        Container(
                          height: 100,
                          width: 100,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Revenue Text
                              Padding(
                                padding: EdgeInsets.only(right: 20),
                                child: Text(
                                    'Revenue',
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                ),
                              ),
                              // $16K text
                              Text(
                                  '\$16K',
                                style: TextStyle(
                                  fontSize: 31,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 25),
                          child: DropdownButton(
                             items: [
                               DropdownMenuItem(
                                   child: Text('Last 7 days'),
                                 value: 'Last 7 days',
                               ),
                               DropdownMenuItem(
                                 child: Text('Last 5 days'),
                                 value: 'Last 5 days',
                               ),
                               DropdownMenuItem(
                                 child: Text('Last 3 days'),
                                 value: 'Last 3 days',
                               ),
                             ],
                              hint: Text(
                                  'Last 7 days',
                                style: TextStyle(
                                  color: Colors.blueAccent,
                                ),
                              ),
                              onChanged: (value){
                               print('Selectd value $value');
                              },
                          ),
                        )
                      ],
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                    ),
                  ),
                Container(
                  child: Image.network(''),
                ),
              ],
            ),
          )

        ],
      ),
    );
  }

  // app bar builder
  AppBar _buildAppBar(){
    return AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Dashboard',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
            DropdownButton(
              items: [
                DropdownMenuItem(
                  child: Text('Tata '),
                  value: 'tata',
                ),
                DropdownMenuItem(
                  child: Text('Reliance'),
                  value: 'reliance',
                ),
                DropdownMenuItem(
                  child: Text('Mahindra'),
                  value: 'mahindra',
                ),
                DropdownMenuItem(
                  child: Text('Billa'),
                  value: 'billa',
                ),
              ],
              onChanged: (value){
                print('Selected company : $value');
              },
              hint: Text(
                  'SelectCompanies',
                style: TextStyle(
                  color: Colors.blueAccent,
                ),
              ),
            )
          ],
        )
    );
  }
}

