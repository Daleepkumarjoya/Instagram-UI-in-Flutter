import 'package:flutter/material.dart';


class TagScreen extends StatefulWidget {
  const TagScreen({super.key});

  @override
  State<TagScreen> createState() => _TagScreenState();
}

class _TagScreenState extends State<TagScreen> {
  var myContent = [
    {"img": "assets/images/DK.jpg"},
    {"img": "assets/images/SP3.jpg"},
    {"img": "assets/images/man2.jpg"},
    {"img": "assets/images/SP6.jpg"},
    {"img": "assets/images/man2.jpg"},
    {"img": "assets/images/SP6.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 3,
        ),
        itemBuilder: (context, index) {
          return Container(
            clipBehavior: Clip.antiAlias,
            height: 124,
            width: 124,
            decoration: BoxDecoration(),
            child: Image.asset(myContent[index]["img"].toString()),
          );
        },itemCount: myContent.length,
      ),
    );
  }
}
