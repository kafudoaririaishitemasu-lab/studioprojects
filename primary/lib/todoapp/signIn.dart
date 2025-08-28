import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/todoapp/signUp.dart';

void main(){
  runApp(myClass());
}
class myClass extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'title',
      debugShowCheckedModeBanner: false,
      home: SignIn(),
    );
  }
}

class SignIn extends StatelessWidget {
  final _userNameController = TextEditingController();
  final _userPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ayush's Login Page",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.white,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('assets/image/ayush.jpg'),
                radius: 60,
              ),
              SizedBox(height: 70,),
              Container(
                width: 300,
                height: 50,
                child: TextField(
                  controller: _userNameController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                      prefixIcon: Icon(
                        Icons.account_circle_sharp,
                      ),
                    labelText: 'Username',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.only(bottom: 50),
                width: 300,
                height: 50,
                child: TextField(
                  obscureText: true,
                  controller: _userPasswordController,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    suffixIcon: IconButton(
                      icon: Icon(
                          Icons.remove_red_eye,
                      ),
                    onPressed: (){

                    },
                    ),
                    labelText: 'Password',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.deepPurple),
                ),
                child: Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                onPressed: (){
                _loginCredentials(_userNameController.text, _userPasswordController.text);
                WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                _userNameController.clear();
                _userPasswordController.clear();
              },

              ),
              Text('Or'),
              ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.deepPurple),
                ),
                child: Text(
                    'Sign Up',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                onPressed: (){
                  Navigator.push(
                    context,MaterialPageRoute(builder: (context) => SignUp()),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}

void _loginCredentials(String userName, String userPassWord){
  userName = userName.trim();
  userPassWord = userPassWord.trim();
  if(userPassWord.isNotEmpty && userName.isNotEmpty){
    print('Login Credintals : \n Username = $userName '
        ' Password = $userPassWord');
  };
}

