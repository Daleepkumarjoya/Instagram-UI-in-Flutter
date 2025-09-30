import 'package:flutter/material.dart';


import 'messageScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var arrContent = [
    {"img": "assets/images/DK.jpg", "name": "Daleep Joya"},
    {"img": "assets/images/inst.png", "name": "Kapeel Joya"},
    {"img": "assets/images/DK.jpg", "name": "sagar Joya"},
    {"img": "assets/images/DK.jpg", "name": "Vishal Joya"},
    {"img": "assets/images/DK.jpg", "name": "Veera Joya"},
    {"img": "assets/images/DK.jpg", "name": "Daleep Joya"},
    {"img": "assets/images/DK.jpg", "name": "Kapeel Joya"},
    {"img": "assets/images/DK.jpg", "name": "sagar Joya"},
    {"img": "assets/images/DK.jpg", "name": "Vishal Joya"},
    {"img": "assets/images/DK.jpg", "name": "Veera Joya"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 88,
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.camera_alt_rounded,color: Colors.white,),
        ),
        title: Text("Instagram", style: TextStyle(fontSize: 25,color: Colors.white,)),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.tv_off_rounded,color: Colors.white,)),
          IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>MessageScreen()));
          }, icon: Icon(Icons.message_rounded,color: Colors.white,)),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 70,
            child: Padding(
              padding: EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(
                        arrContent[index]["img"].toString(),
                      ),
                    ),
                  );
                },
                itemCount: arrContent.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          SizedBox(
            height: 30,
            child: Padding(
                padding:EdgeInsets.only(left: 20),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(padding:
                  EdgeInsets.all(8),
                    child: Text(arrContent[index]["name"].toString(),style: TextStyle(fontSize: 12),),
                  );
                },
                itemCount: arrContent.length,
                scrollDirection: Axis.horizontal,
              ),
            )
          ),
          Container(
            height: 60,
            width: double.infinity,
            color: Colors.black12,
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage("assets/images/DK.jpg"),
              ),
              title: Text("Daleep joya",style: TextStyle(fontSize: 13,color: Color(0xff9f9f9f)
              ),),
              subtitle: Text("Daharki City",style: TextStyle(color: Color(0xff9f9f9f),fontSize: 11),),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.more_vert,color: Colors.white,)),
            ),
          ),
          SizedBox(height: 8,),
          Container(
            height: 375,
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(

            ),
            child: Image.asset("assets/images/man1.webp",fit: BoxFit.cover,)
          ),
          Row(
            children: [
              SizedBox(height: 30,width: 20,),
              Icon(Icons.favorite,color: Colors.white,),
              SizedBox(height: 30,width: 20,),
              Icon(Icons.comment,color: Colors.white,),
              SizedBox(height: 30,width: 20,),
              Icon(Icons.messenger,color: Colors.white,),
              SizedBox(height: 30,width: 190,),
              Icon(Icons.save_alt,color: Colors.white,)
            ],
          ),
          SizedBox(height: 10,),
          Row(
            children: [
              SizedBox(width: 20,),
              Icon(Icons.rounded_corner,color: Colors.white,),
              SizedBox(height: 5,),
              Text("Liked by Daleep Kumar Joya and 44 others ",style: TextStyle(fontSize: 13,color: Color(0xfff9f9f9)),)
            ],
          )
        ],
      ),
    );
  }
}
