import 'package:flutter/material.dart';

class YouScreen extends StatefulWidget {
  const YouScreen({super.key});

  @override
  State<YouScreen> createState() => _YouScreenState();
}

class _YouScreenState extends State<YouScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 48,
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.only(left: 20, top: 15),
                  child: Text(
                    "Follow Request",
                    style: TextStyle(fontSize: 15, color: Color(0xff9f9f9f)),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Text("New", style: TextStyle(fontSize: 15,color: Colors.white)),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 40,
                          backgroundImage: AssetImage("assets/images/man2.jpg"),
                        ),
                        title: Text(
                          "Daleep Kumar Joya",
                          style: TextStyle(fontSize: 13,color: Colors.white),
                        ),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.rectangle_rounded,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Text("Today", style: TextStyle(fontSize: 15,color: Colors.white)),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 40,
                          backgroundImage: AssetImage("assets/images/man1.webp"),
                        ),
                        title: Text("Kapeel Joya", style: TextStyle(fontSize: 13,color: Colors.white)),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.rectangle_rounded,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Text("This Week", style: TextStyle(fontSize: 15,color: Colors.white)),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 40,
                          backgroundImage: AssetImage("assets/images/man2.jpg"),
                        ),
                        title: Text("vishal Joya", style: TextStyle(fontSize: 13,color: Colors.white)),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.rectangle_rounded,color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                          leading: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage("assets/images/man1.webp"),
                          ),
                          title: Text("vishal Joya", style: TextStyle(fontSize: 13,color: Colors.white)),
                          subtitle: Text(
                            "Following for 3 days",
                            style: TextStyle(fontSize: 13, color: Colors.white),
                          ),
                          trailing: Container(
                            height: 30,
                            width: 88,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.white54
                                ),
                                borderRadius: BorderRadius.circular(3)
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Text("Message", style: TextStyle(fontSize: 13,color: Colors.white)),
                            ),
                          )
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                          leading: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage("assets/images/man2.jpg"),
                          ),
                          title: Text("vishal Joya", style: TextStyle(fontSize: 13,color: Colors.white)),
                          subtitle: Text(
                            "Following for 3 days",
                            style: TextStyle(fontSize: 13,color: Colors.white),
                          ),
                          trailing: Container(
                            height: 30,
                            width: 88,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: Colors.white54
                                ),
                                borderRadius: BorderRadius.circular(3)
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Text("Message", style: TextStyle(fontSize: 13,color: Colors.white)),
                            ),
                          )
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 106,
                width: double.infinity,
                child: Column(
                  children: [
                    SizedBox(height: 10),
                    Padding(
                      padding: EdgeInsets.only(left: 2, top: 8),
                      child: ListTile(
                          leading: CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage("assets/images/man2.jpg"),
                          ),
                          title: Text("vishal Joya", style: TextStyle(fontSize: 13,color: Colors.white)),
                          subtitle: Text(
                            "Following for 3 days",
                            style: TextStyle(fontSize: 13,color: Colors.white),
                          ),
                          trailing: Container(
                            height: 30,
                            width: 88,
                            decoration: BoxDecoration(
                                color: Colors.blue,
                                border: Border.all(
                                    color: Colors.white54
                                ),
                                borderRadius: BorderRadius.circular(3)
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Text("Message", style: TextStyle(fontSize: 13,color: Colors.white)),
                            ),
                          )
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
    );
  }
}
