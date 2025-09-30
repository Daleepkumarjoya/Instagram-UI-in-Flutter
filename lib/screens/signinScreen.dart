import 'package:flutter/material.dart';
import 'package:instagrame_ui/ui_helper.dart';

import 'LoginScreen.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 10),
            Helper.CustomImage(myImg: "inst.png"),
            SizedBox(height: 10),
            Helper.CustomTextField(
              controller: emailController,
              text: "Email",
              hide: false,
            ),
            SizedBox(height: 10),
            Helper.CustomTextField(
              controller: passwordController,
              text: "Password",
              hide: true,
            ),
            SizedBox(height: 10),
            Helper.CustomTextField(
              controller: usernameController,
              text: "UserName",
              hide: false,
            ),
            SizedBox(height: 20),
            Helper.CustomButton(callBack: () {}, buttonName: 'Sign Up'),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("already have an account", style: TextStyle(fontSize: 16)),
                Helper.CustomTextButton(
                  callBack: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  text: 'Sign In',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
