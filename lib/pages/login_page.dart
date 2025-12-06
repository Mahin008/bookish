
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../auth/auth_service.dart';
import '../components/my_button.dart';
import '../components/my_text_field.dart';
class LoginPage extends StatefulWidget {
  void Function() onTap;
  LoginPage({super.key,required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController _emailController= TextEditingController();
  TextEditingController _passController= TextEditingController();
  bool isLoading=false;
  Future<void>login(BuildContext context) async{
    setState(() {
      isLoading=true;
    });
    try{
      AuthService _authService=AuthService();
      await _authService.signInWithEmailAndPass(_emailController.text, _passController.text);

    } on FirebaseAuthException catch(e){
      showDialog(
          context: context,
          builder: (context)=> AlertDialog(title: Text(e.toString()),),
      );
    } finally{
      setState(() {
        isLoading=false;
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100,),
                CircleAvatar(child: Image(image: AssetImage('assets/Bookish_Logo.png')),radius: 65,),
                Text("Welcome Book Lover!!",style: TextStyle(fontSize: 20),),
                SizedBox(height: 20,),
                MyTextField(hintTxt: "Email",isObscure: false,txtController: _emailController,),
                SizedBox(height: 20,),
                MyTextField(hintTxt: "Password",isObscure: true,txtController: _passController,),
                SizedBox(height: 15,),
                MyButton(buttonTxt: "Login",onTap: ()=>login(context),isLoading: isLoading,),
                SizedBox(height: 15,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?"),
                    SizedBox(width: 10,),
                    GestureDetector(child: Text("Register",style: TextStyle(fontWeight: FontWeight.bold),),onTap: widget.onTap,),
                  ],
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
