import 'package:flutter/material.dart';
import 'package:instagrame_ui/screens/signinScreen.dart';
import 'package:instagrame_ui/ui_helper.dart';

import 'homeScreen.dart';
import 'myBottumNav.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Helper.CustomImage(myImg: "inst.png"),
            SizedBox(height: 10),
            Helper.CustomTextField(
              controller: emailController,
              text: 'Email',
              hide: false,
            ),
            SizedBox(height: 20),
            Helper.CustomTextField(
              controller: passwordController,
              text: 'Password',
              hide: true,
            ),
            Padding(
              padding: EdgeInsets.only(right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Helper.CustomTextButton(
                    callBack: () {},
                    text: 'Forgot password?',
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Helper.CustomButton(callBack: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => bottomNavBar()),);
            }, buttonName: "Login"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account", style: TextStyle(fontSize: 16)),
                Helper.CustomTextButton(
                  callBack: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => SigninScreen()),
                    );
                  },
                  text: 'Sign Up',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
