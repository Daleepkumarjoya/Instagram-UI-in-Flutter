import 'package:flutter/material.dart';
import 'package:instagrame_ui/ui_helper.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  var arrContent = [
    {
      "img":"DK.jpg",
    },
    {
      "img":"DK.jpg",
    },
    {
      "img":"DK.jpg",
    },
    {
      "img":"DK.jpg",
    },
    {
      "img":"DK.jpg",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(height: 40),
          Row(
            children: [
              SizedBox(width: 10),
              Container(
                height: 36,
                width: 327,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xFF262626),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: TextField(
                    cursorColor: Colors.white,
                    controller: searchController,
                    decoration: InputDecoration(
                      labelStyle: TextStyle(color: Colors.white),
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search,color: Colors.white,),
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF8E8E93),
                        fontWeight: FontWeight.normal,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Icon(Icons.live_tv, size: 30,color: Colors.white,),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(height: 8, width: 8),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.tv, size: 15,color: Colors.white,),
                    SizedBox(width: 5),
                    Text(
                      'IGTV',
                      style: TextStyle(fontSize: 14, color: Color(0xfff9f9f9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_rounded, size: 15,color: Colors.white,),
                    SizedBox(width: 5),
                    Text(
                      'Shop',
                      style: TextStyle(fontSize: 14, color: Color(0xfff9f9f9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Style',
                      style: TextStyle(fontSize: 14, color: Color(0xfff9f9f9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sports',
                      style: TextStyle(fontSize: 14, color: Color(0xfff9f9f9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Container(
                height: 32,
                width: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Auto',
                      style: TextStyle(fontSize: 14, color: Color(0xfff9f9f9)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 3,
              ),
              itemBuilder: (context, index) {
                return Container(
                  clipBehavior: Clip.antiAlias,
                  height: 124,
                  width: 124,
                  decoration: BoxDecoration(),
                  // child: Helper.CustomImage(
                  //   myImg: arrContent[index]["images"].toString(),
                  // ),
                  child: Helper.CustomImage(myImg: arrContent[index]["img"].toString())
                );
              },
              itemCount: arrContent.length,
            ),
          ),
        ],
      ),
    );
  }
}
