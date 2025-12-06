import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../auth/auth_service.dart';
import '../components/my_button.dart';
import '../components/my_text_field.dart';
class RegistrationPage extends StatefulWidget {
  void Function() onTap;
  RegistrationPage({super.key, required this.onTap});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController _emailController= TextEditingController();

  final TextEditingController _passController= TextEditingController();

  final TextEditingController _confmPassController= TextEditingController();
  bool isLoading=false;
  Future<void>register(BuildContext context) async{
    setState(() {
      isLoading=true;
    });
    try {
      AuthService _authService= AuthService();
      _authService.signUpWithEmailAndPass(_emailController.text, _passController.text);
    } on FirebaseAuthException catch (e) {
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
                SizedBox(height: 70,),
                CircleAvatar(child: Image(image: AssetImage('assets/Bookish_Logo.png')),radius: 65,),
                Text("Create a new account",style: TextStyle(fontSize: 15),),
                Text("To Read Share and Enjoy!!",style: TextStyle(fontSize: 15),),
                SizedBox(height: 20,),
                MyTextField(hintTxt: "Email",isObscure: false,txtController: _emailController,),
                SizedBox(height: 20,),
                MyTextField(hintTxt: "Password",isObscure: true,txtController: _passController,),
                SizedBox(height: 15,),
                MyTextField(hintTxt: "Confirm Password",isObscure: true,txtController: _confmPassController,),
                SizedBox(height: 15,),
                MyButton(buttonTxt: "Register", onTap: ()=>register(context),isLoading: isLoading,),
                SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?"),
                    SizedBox(width: 10,),
                    GestureDetector(child: Text("Login",style: TextStyle(fontWeight: FontWeight.bold),),onTap: widget.onTap,),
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
