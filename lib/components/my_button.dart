import 'package:flutter/material.dart';
class MyButton extends StatelessWidget {
  String buttonTxt;
  void Function() onTap;
  bool isLoading = false;
  MyButton({super.key, required this.buttonTxt, required this.onTap, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10,horizontal: 125),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.orange),
        margin: EdgeInsets.all(2),
        child: isLoading?SizedBox(
          height: 25,
          width:25,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 3,
          ),
        ) :Text(buttonTxt,style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 18),),
      ),
    );
  }
}
