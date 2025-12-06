import 'package:bookish/auth/auth_service.dart';
import 'package:bookish/components/genre_dropdown.dart';
import 'package:bookish/components/my_button.dart';
import 'package:bookish/components/my_text_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
class AddBooks extends StatefulWidget {

  AddBooks({super.key});

  @override
  State<AddBooks> createState() => _AddBooksState();
}

class _AddBooksState extends State<AddBooks> {
  final AuthService _authService = AuthService();


  TextEditingController titleController= TextEditingController();

  TextEditingController authorController= TextEditingController();

  TextEditingController genreController= TextEditingController();

  TextEditingController descriptionController= TextEditingController();
  bool isLoading=false;
  DatabaseReference databaseRef= FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app',
  ).ref('Books');
  Future<void>addBooks(BuildContext context) async{
    final user = FirebaseAuth.instance.currentUser;
    final userId= user?.uid ?? 'anonymous';
    setState(() {
      isLoading=true;
    });
    try{
      await databaseRef.child(DateTime.now().millisecondsSinceEpoch.toString()).set(
          {
            'book_id': DateTime.now().millisecondsSinceEpoch.toString(),
            'title': titleController.text.toString(),
            'author_name': authorController.text.toString(),
            'genre': genreController.text.toString(),
            'description': descriptionController.text.toString(),
            'owner_id': userId,
          }

      );
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Book Added Successfully")));
      titleController.clear();
      authorController.clear();
      genreController.clear();
      descriptionController.clear();

    } catch (e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Book Added Successfully: $e"),backgroundColor: Colors.green,));
    } finally{
      setState(() {
        isLoading=false;
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Books",style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        leading: Icon(Icons.add_box_outlined),
        backgroundColor: Colors.orange[300],
        actions: [
          IconButton(
              onPressed: (){
                _authService.signOut();
              },
              icon: Icon(Icons.logout)
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50,),
              MyTextField(hintTxt: "Title", isObscure: false, txtController: titleController),
              SizedBox(height: 30,),
              MyTextField(hintTxt: "Author Name", isObscure: false, txtController: authorController),
              SizedBox(height: 30,),
              GenreDropdown(genreController: genreController),
              SizedBox(height: 30,),
              MyTextField(hintTxt: "Description", isObscure: false, txtController: descriptionController),
              SizedBox(height: 30,),
              MyButton(buttonTxt: "Add Book", onTap: ()=>addBooks(context),isLoading: isLoading,),
            ],
          ),
        ),
      ),
    );
  }
}
