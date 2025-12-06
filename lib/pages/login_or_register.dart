import 'dart:io';
import 'package:bookish/pages/registration_page.dart';
import 'package:flutter/material.dart';

import 'login_page.dart';
class LoginOrRegister extends StatefulWidget {


  LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  bool showLoginPage = true;

  onTap(){
    setState(() {
      showLoginPage =! showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if(showLoginPage){
      return LoginPage(onTap: onTap,);
    }else{
      return RegistrationPage(onTap: onTap,);
    }
  }
}
