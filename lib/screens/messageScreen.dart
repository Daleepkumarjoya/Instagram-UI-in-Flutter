import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';


class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  TextEditingController SearchController = TextEditingController();
  var arrContent = [
    {
      "img": "assets/images/man2.jpg",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man4.jpg",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man2.jpg",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
    {
      "img": "assets/images/man1.webp",
      "name": "DaleepKumar",
      "LastMessage": "Have a nice day bro",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        toolbarHeight: 88,
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(CupertinoIcons.back,color: Colors.white,)),
        title: Text(
          "Daleep Kumar",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xfff9f9f9),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.add, size: 20,color: Colors.white,)),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                height: 40,
                width: 360,
                decoration: BoxDecoration(
                  color: Color(0xff262626),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: 3),
                  child: TextField(
                    controller: SearchController,
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                      arrContent[index]["img"].toString(),
                    ),
                  ),
                  title: Text(arrContent[index]["name"].toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14,color: Colors.white,),),
                  subtitle: Text(arrContent[index]["LastMessage"].toString(),style: TextStyle(fontSize: 14,color: Colors.grey),),
                  trailing: IconButton(onPressed: (){}, icon: Icon(Icons.camera_alt,color: Colors.white,)),
                );
              },
              itemCount: arrContent.length,
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 80,
        width: double.infinity,
        child: ElevatedButton(onPressed: (){}, child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt,size: 30,),
            SizedBox(width: 7,),
            Text("Camera",style: TextStyle(fontSize: 13,color: Color(0xff3897f0)),)
          ],
        ))
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
