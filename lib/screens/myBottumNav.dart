import 'package:flutter/material.dart';

import 'HeartScreen.dart';
import 'PostScreen.dart';
import 'ProfileScreen.dart';
import 'SearchScreen.dart';
import 'homeScreen.dart';

class bottomNavBar extends StatefulWidget {
  const bottomNavBar({super.key});

  @override
  State<bottomNavBar> createState() => _bottomNavBarState();
}

class _bottomNavBarState extends State<bottomNavBar> {
  int CurrentIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    SearchScreen(),
    PostScreen(),
    HeartScreen(),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: CurrentIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        onTap: (index){
          setState(() {
            CurrentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home,size: 40,), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search,size: 40,), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.post_add,size: 40,), label: 'Post'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite,size: 40,),
            label: 'Like',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_rounded,size: 40,),
            label: 'Profile',
          ),
        ],
      ),
      body: IndexedStack(children: pages, index: CurrentIndex),
    );
  }
}
