


import 'package:flutter/material.dart';

import 'Home.dart';

void main(){

  runApp(
    MaterialApp(
      home:  Login() ,
    )
  );
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController _txtEmail = TextEditingController();
  TextEditingController _txtPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                  padding: EdgeInsets.only(left: 20, right: 20, bottom: 10),
                  child: TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration:  InputDecoration(
                        labelText: "Email"
                    ),
                    onChanged: ( String txtEmail){

                    },
                    controller: _txtEmail,
                  ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20, bottom: 10),
                child: TextField(
                  keyboardType: TextInputType.text,
                  obscureText: true,
                  decoration:  InputDecoration(
                      labelText: "Password"
                  ),
                  onChanged: ( String txtEmail){

                  },
                  controller: _txtPassword,
                ),
              ),
              ElevatedButton(
                  onPressed: (){
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context)=> Home()) );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    fixedSize: Size(380, 40)

                  ),
                  child: Text("Login")
              )
            ],
          ),
        ),
      ),
    );
  }
}
