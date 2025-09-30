import 'package:flutter/material.dart';

class TagPostScreen extends StatefulWidget {
  const TagPostScreen({super.key});

  @override
  State<TagPostScreen> createState() => _TagPostScreenState();
}

class _TagPostScreenState extends State<TagPostScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text("Tag Post Screen"),
      ),
    );
  }
}
