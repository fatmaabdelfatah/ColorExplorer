import 'package:flutter/material.dart';
import 'package:flutter_session2/main.dart';

import 'MainShell.dart';
class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController name = TextEditingController();

  TextEditingController userName = TextEditingController();

  TextEditingController pass = TextEditingController();
  bool isHidden = true;

  GlobalKey<FormState> formKey = GlobalKey();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 70,),
              CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xff6EC9F7),
                child: Icon(Icons.bolt_outlined,size: 48,color: Colors.white,),
              ),
              SizedBox(height: 20,),
              Text("Unlock the world of vibrant palettes and inspiration.",
              textAlign: TextAlign.center,
              style:
              TextStyle(
                  color: Color(0x47323239),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
              )),
              SizedBox(height: 40),
              Align(
                  alignment: Alignment.topLeft,
                  child: Text("Welcome back",textAlign: TextAlign.left,style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold),)),
              SizedBox(height: 10,),
              Align(
                  alignment: Alignment.topLeft,
                  child: Text("Enter your details to explore colors",textAlign: TextAlign.left,style: TextStyle(fontSize: 14,color: Color(0x47323239),),)),
              SizedBox(height: 20,),
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Your name";
                  }
                  return null;
                },
                controller: name,
                decoration: InputDecoration(
                  labelText: "Name",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Your username";
                  }
                  return null;
                },
                controller: userName,
                decoration: InputDecoration(
                  labelText: "Username",

                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)
                  ),
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                obscureText: isHidden,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Your password";
                  }
                  return null;
                },
                controller: pass,
                decoration: InputDecoration(
                  labelText: "Password",

                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),

                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isHidden? Icons.visibility_off:Icons.visibility,
                    ),
                    onPressed: (){
                      setState(() {
                        isHidden=!isHidden;
                      });
                    },
                  )
                ),
              ),
              SizedBox(height: 30,),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    onPressed: (){
                      if(formKey.currentState!.validate()){
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => MainShell(name: name.text,userName: userName.text,),));
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff6EC9F7),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                    child: Text("Login",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}