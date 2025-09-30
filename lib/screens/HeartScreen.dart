import 'package:flutter/material.dart';

import 'YouScreen.dart';
import 'followingScreen.dart';


class HeartScreen extends StatefulWidget {
  const HeartScreen({super.key});

  @override
  State<HeartScreen> createState() => _HeartScreenState();
}

class _HeartScreenState extends State<HeartScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 2,
        child:Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            bottom: TabBar(
                indicatorColor: Colors.white,
                indicatorSize: TabBarIndicatorSize.tab,
                unselectedLabelColor: Colors.grey,
                labelColor: Colors.white,
                tabs: [
                  Tab(text: 'Following',),
                  Tab(text: 'You',),
                ]
            ),
          ),
          body: TabBarView(children: [
            FollowingScreen(),
            YouScreen(),
          ]),
        ),
    );
  }
}

