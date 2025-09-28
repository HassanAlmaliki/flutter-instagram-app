import 'package:insagram_app/constants/ButtonItem.dart';
import 'package:insagram_app/constants/DefaultButton.dart';
import 'package:insagram_app/constants/MyLinkWell.dart';
import 'package:insagram_app/constants/Navigators.dart';
import 'package:insagram_app/constants/SizeOfConfig.dart';
import 'package:insagram_app/constants/TextForm.dart';
import 'package:insagram_app/screens/SignUp.dart';
import 'package:flutter/material.dart';
import 'package:insagram_app/widgets/view_manager.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  String? Email;
  String? Password;
  bool? newuser;
  String errorText = '';

  @override
  Widget build(BuildContext context) {
    SizeOfConfig().init(context);
    return Scaffold(
      backgroundColor: const Color(0xCC0C2655),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: getheightScreen(20)),
                const Text(
                  'SIGN IN',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: getheightScreen(60)),
                TextForm(
                  obscureText: false,
                  icon: Icons.email,
                  mykey: TextInputType.emailAddress,
                  labeText: 'Email',
                  validation: (value) {},
                  press: (value) {
                    Email = value;
                  },
                  showVisibilityToggle: false,
                ),
                SizedBox(height: getheightScreen(40)),
                TextForm(
                  obscureText: true,
                  icon: Icons.lock_outline,
                  mykey: TextInputType.text,
                  labeText: 'Password',
                  validation: (value) {},
                  press: (value) {
                    Password = value;
                  },
                  showVisibilityToggle: true,
                ),
                SizedBox(height: getheightScreen(20)),
                if (errorText.isNotEmpty)
                  Text(
                    errorText,
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 3,
                          offset: const Offset(1, 3),
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: getheightScreen(20)),
                defaultButton('Sign In', () {
                  setState(() {
                    if (Email == null || Email!.isEmpty || Password == null || Password!.isEmpty) {
                      errorText = "Some fields are Empty";
                    } else if (Email == "hassan@gmail.com" && Password == '123') {
                      errorText = "";
                      pushNavigators(ViewManager(), context);
                    } else {
                      errorText = 'The Email or Password are Wrong';
                    }
                  });
                }),
                SizedBox(height: getheightScreen(30)),
                const Text(
                  'OR',
                  style: TextStyle(fontSize: 30, color: Colors.white),
                ),
                SizedBox(height: getheightScreen(30)),
                ButtonItem('assets/svg/facebook1.svg', 'Continue With Facebook', () {}, context),
                SizedBox(height: getheightScreen(30)),
                ButtonItem('assets/svg/Google.svg', 'Continue With Google', () {}, context),
                SizedBox(height: getheightScreen(30)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "If You don't have An Account? ",
                      style: TextStyle(fontSize: 18, color: Color(0xfff8f8f8)),
                    ),
                    myInkWell('Sign Up', () {
                      pushNavigators(LogeIn(), context);
                    })
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}