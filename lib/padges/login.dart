import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_first_app/padges/Homepages.dart';
import 'package:my_first_app/padges/signup.dart';
import 'package:my_first_app/widget/custom_contaner.dart';
import 'package:my_first_app/widget/custom_text_field.dart';
import 'package:my_first_app/widget/primarycolor.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool ischecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Gap(50),

                Container(
                  width: 200,
                  height: 200,
                  color: Colors.white,
                  child: Image.asset('assets/light.png', fit: BoxFit.contain),
                ),

                Gap(40),
                Text(
                  "Welcome Dear!",
                  style: GoogleFonts.fredoka(
                    textStyle: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Gap(5),
                Text(
                  "sign in to access your account",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                Gap(30),
                CustomTextField(
                  hintText: "Enter Your Email",
                  suffixIcon: Icons.email_outlined,
                ),
                Gap(16),
                CustomTextField(
                  hintText: "Enter Your Password",
                  suffixIcon: Icons.lock_outline,
                ),
                Gap(8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Transform.scale(
                            scale: 0.7,
                            child: Checkbox(
                              value: ischecked,
                              onChanged: (value) {
                                setState(() {
                                  ischecked = value!;
                                });
                              },
                            ),
                          ),
                          Text("Remember Me", style: TextStyle(fontSize: 14)),
                          Text(
                            " forgot password?",
                            style: TextStyle(fontSize: 14, color: primarycolor),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(25),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (c) => HomePage()),
                    );
                  },
                  child: CustomContaner(text: "Login"),
                ),
                Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?  "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (c) => Signup()),
                        );
                      },
                      child: Text(
                        " Sign up",
                        style: TextStyle(color: primarycolor),
                      ),
                    ),
                  ],
                ),
                Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
