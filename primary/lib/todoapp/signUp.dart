import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/todoapp/signIn.dart';

class SignUp extends StatelessWidget{

  final _userNameController = TextEditingController();
  final _userPasswordController = TextEditingController();
  final _userEmailController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Ayush's Sign Up Page",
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
                backgroundImage: AssetImage('assets/image/ayush2.jpg'),
                radius: 60,
              ),
              SizedBox(height: 40,),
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
                width: 300,
                height: 50,
                child: TextField(
                  controller: _userEmailController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    prefixIcon: Icon(
                      Icons.alternate_email_outlined,
                    ),
                    labelText: 'E-mail',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.only(bottom: 20),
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
                  'Sign up',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                  ),
                ),
                onPressed: (){
                _signUpCredentials(_userNameController.text,
                    _userPasswordController.text,_userEmailController.text);
                WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
                _userNameController.clear();
                _userPasswordController.clear();
                _userEmailController.clear();
              },

              ),
              Text('Or'),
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
                  Navigator.push(
                    context, MaterialPageRoute(builder: (context) => SignIn()),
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
void _signUpCredentials(String userName, String userPassWord,
    String userEmail){
  userName = userName.trim();
  userPassWord = userPassWord.trim();
  userPassWord = userPassWord.trim();
  userEmail = userEmail.trim();
  if(userPassWord.isNotEmpty && userName.isNotEmpty && userEmail.isNotEmpty){
    print('Sign Up Credentials : \n Username = $userName '
        ' Password = $userPassWord  E-mail = $userEmail');
  };
}