import 'package:flutter/material.dart';
import 'package:instagrame_ui/screens/tagPost.dart';
import 'package:instagrame_ui/screens/tagScreen.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.lock,color: Colors.white,)),
              Text(
                "DK Joya",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white,),
              ),
            ],
          ),
          actions: [IconButton(onPressed: () {}, icon: Icon(Icons.menu,color: Colors.white,))],
        ),
        body: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(height: 20),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/man1.webp"),
                ),
                SizedBox(width: 50),
                Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          "54",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Post",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 30),
                    Column(
                      children: [
                        SizedBox(width: 50),
                        Text(
                          "834",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Followers",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20),
                    Column(
                      children: [
                        SizedBox(width: 50),
                        Text(
                          "162",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "Following",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              children: [
                SizedBox(width: 30),
                Text(
                  "Daleep joya",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500,color: Colors.white,),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                SizedBox(width: 30),
                Text(
                  "Daleep joya is Senior Software Engineer",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500,color: Colors.white,),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                SizedBox(width: 30),
                Text(
                  "Everything is a Design",
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500,color: Colors.white,),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 40,
              width: 360,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                child: Text(
                  "Edit Profile",
                  style: TextStyle(color: Colors.black, fontSize: 13),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Column(
                  children: [
                    CircleAvatar(
                      // backgroundColor: Colors.black,
                      radius: 35,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add, size: 40),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text("New", style: TextStyle(color: Colors.white,)),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.black,
                      radius: 35,
                      backgroundImage: AssetImage("assets/images/man1.webp"),
                    ),
                    SizedBox(height: 5),
                    Text("Friends", style: TextStyle(color: Colors.white,)),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.black,
                      radius: 35,
                      backgroundImage: AssetImage("assets/images/man2.jpg"),
                    ),
                    SizedBox(height: 5),
                    Text("Friends", style: TextStyle(color: Colors.white,)),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.black,
                      radius: 35,
                      backgroundImage: AssetImage("assets/images/man1.webp"),
                    ),
                    SizedBox(height: 5),
                    Text("Friends", style: TextStyle(color: Colors.white,)),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 50,
              child: AppBar(
                backgroundColor: Colors.black,
                bottom: TabBar(
                  indicatorColor: Colors.white,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: [
                    Tab(icon: Icon(Icons.grid_4x4_outlined, size: 35,color: Colors.white,)),
                    Tab(icon: Icon(Icons.tag_faces_outlined, size: 40,color: Colors.white,)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(children: [TagScreen(), TagPostScreen()]),
            ),
          ],
        ),
      ),
    );
  }
}
