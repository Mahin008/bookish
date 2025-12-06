import 'package:bookish/auth/auth_service.dart';
import 'package:flutter/material.dart';

import '../widgets/add_books.dart';
import '../widgets/feed_view.dart';
import '../widgets/requested_books.dart';
class HomePage extends StatefulWidget {

  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex=0;
  List<Widget> bottomNavWidgetList=[
    FeedView(),
    AddBooks(),
    RequestedBooksPage(),
  ];
  AuthService _authService= AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        children: bottomNavWidgetList,
        index: _currentIndex,
      ),
      bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.grey,
          selectedItemColor: Colors.orange,
          currentIndex: _currentIndex,
          onTap: (index){
            setState(() {
              _currentIndex=index;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.newspaper_rounded),
              label: "Feed",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_box_outlined),
              label: "Add Books",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              label: "Book Requests",
            ),
          ]
      ),
    );
  }
}
