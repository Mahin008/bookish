import 'package:bookish/auth/auth_service.dart';
import 'package:bookish/components/my_text_field.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';

import '../pages/book_details.dart';
class FeedView extends StatefulWidget {

  FeedView({super.key});

  @override
  State<FeedView> createState() => _FeedViewState();
}

class _FeedViewState extends State<FeedView> {
  AuthService _authService= AuthService();

  TextEditingController txtController=TextEditingController();

  final ref= FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: 'https://bookish-e25f8-default-rtdb.asia-southeast1.firebasedatabase.app'
  ).ref('Books');
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    txtController.addListener(() {
      setState(() {});
    });
  }
  void dispose() {
    txtController.dispose();
    super.dispose();
  }
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Feed",style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        leading: Icon(Icons.newspaper_sharp),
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
      body: Column(
        children: [
          SizedBox(height: 20,),
          MyTextField(hintTxt: "Search", isObscure: false, txtController: txtController),
          SizedBox(height: 20,),
          Expanded(
            child: FirebaseAnimatedList(
                query: ref,
                itemBuilder: (context,snapshot,animation,index){
                  final title=snapshot.child('title').value.toString();
                  final author_name=snapshot.child('author_name').value.toString();
                  final genre=snapshot.child('genre').value.toString();
                  final search = txtController.text.toLowerCase();
                  if (txtController.text.isEmpty ||
                      title.toLowerCase().contains(search) ||
                      author_name.toLowerCase().contains(search) ||
                      genre.toLowerCase().contains(search)) {

                    // 👇 HERE IS YOUR onTap
                    return ListTile(
                      leading: const Icon(Icons.book_outlined, size: 35),
                      title: Text(title),
                      subtitle: Text(author_name),
                      onTap: () {
                        // 🔹 Navigate to BookDetailsPage
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookDetailsPage(
                              bookId: snapshot.key ?? '',
                            ),
                          ),
                        );
                      },
                    );
                  }
                  else{
                    return Container();
                  }

                }




                )
            ),

        ],
      ),
    );
  }
}
