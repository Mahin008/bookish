import 'package:flutter/material.dart';
class MyTextField extends StatefulWidget {
  String hintTxt;
  bool isObscure;
  TextEditingController txtController;
  MyTextField({super.key, required this.hintTxt, required this.isObscure, required this.txtController});

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 25),
      child: TextField(
        controller: widget.txtController,
        obscureText: widget.isObscure,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          hintText: widget.hintTxt,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.orange),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Colors.green)
          )
        ),
      ),
    );
  }
}
