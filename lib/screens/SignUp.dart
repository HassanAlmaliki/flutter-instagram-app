import 'package:insagram_app/constants/DefaultButton.dart';
import 'package:insagram_app/constants/MyLinkWell.dart';
import 'package:insagram_app/constants/Navigators.dart';
import 'package:insagram_app/constants/SizeOfConfig.dart';
import 'package:insagram_app/constants/TextForm.dart';
import 'package:insagram_app/screens/SignIn.dart';
import 'package:flutter/material.dart';

class LogeIn extends StatefulWidget {
  const LogeIn({Key? key}) : super(key: key);

  @override
  State<LogeIn> createState() => _LogeInState();
}

class _LogeInState extends State<LogeIn> {
  String? Username;
  String? Email;
  String? Password;
  String? confirmPassword;
  String errorText = '';

  @override
  Widget build(BuildContext context) {
    SizeOfConfig().init(context);
    return Scaffold(
      backgroundColor: const Color(0xCC0C2655),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: 60,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    const Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 50),
                    TextForm(
                      icon: Icons.person_outline,
                      obscureText: false,
                      mykey: TextInputType.emailAddress,
                      labeText: "Username",
                      validation: (value) {},
                      press: (value) {
                        Username = value;
                      },
                      showVisibilityToggle: false,
                    ),
                    const SizedBox(height: 30),
                    TextForm(
                      icon: Icons.email,
                      obscureText: false,
                      mykey: TextInputType.emailAddress,
                      labeText: "Email",
                      validation: (value) {},
                      press: (value) {
                        Email = value;
                      },
                      showVisibilityToggle: false,
                    ),
                    const SizedBox(height: 30),
                    TextForm(
                      icon: Icons.lock_outline,
                      obscureText: true,
                      mykey: TextInputType.text,
                      labeText: "Password",
                      validation: (value) {},
                      press: (value) {
                        Password = value;
                      },
                      showVisibilityToggle: true,
                    ),
                    const SizedBox(height: 30),
                    TextForm(
                      icon: Icons.lock_outline,
                      obscureText: true,
                      mykey: TextInputType.text,
                      labeText: "Confirm Password",
                      validation: (value) {},
                      press: (value) {
                        confirmPassword = value;
                      },
                      showVisibilityToggle: true,
                    ),
                    const SizedBox(height: 40),
                    if (errorText.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          errorText,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    defaultButton('Sign Up', () {
                      setState(() {
                        if (Username == null ||
                            Username!.isEmpty ||
                            Email == null ||
                            Email!.isEmpty ||
                            Password == null ||
                            Password!.isEmpty ||
                            confirmPassword == null ||
                            confirmPassword!.isEmpty) {
                          errorText = "Some fields are Empty";
                        } else if (Password != confirmPassword) {
                          errorText = "Passwords do not match";
                        } else if (Username == "Hassan" &&
                            Email == "hassan@gmail.com" &&
                            Password == "123") {
                          errorText = "";
                          pushNavigators(SignIn(), context);
                        } else {
                          errorText = 'The Username or Email or Password are Wrong';
                        }
                      });
                    }),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Do you have an account? ",
                          style: TextStyle(fontSize: 18, color: Color(0xfff8f8f8)),
                        ),
                        myInkWell(" Sign In", () {
                          pushNavigators(SignIn(), context);
                        }),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}