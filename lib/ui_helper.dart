import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Helper {
  static CustomTextField({
    required TextEditingController controller,
    required String text,
    required bool hide,
  }) {
    return Container(
      padding: EdgeInsets.all(8),
      height: 44,
      width: 343,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        obscureText: hide,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.normal,
            color: Colors.black,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  static CustomImage({required String myImg}) {
    return Image.asset("assets/images/$myImg", fit: BoxFit.fill);
  }

  static CustomTextButton({
    required VoidCallback callBack,
    required String text,
  }) {
    return TextButton(
      onPressed: () {
        callBack();
      },
      child: Text(
        text,
        style: TextStyle(color: Color(0xFF3797EF), fontSize: 14),
      ),
    );
  }

  static CustomButton({
    required VoidCallback callBack,
    required String buttonName,
  }) {
    return SizedBox(
      width: 343,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          callBack();
        },style: ElevatedButton.styleFrom(backgroundColor: Colors.black,shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5)
      ),),
        child: Center(
          child: Text(buttonName, style: TextStyle(fontSize: 14,color: Colors.white)),
        ),
      ),
    );
  }
}
