import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_first_app/padges/Homepages.dart';
import 'package:my_first_app/padges/login.dart';
import 'package:my_first_app/widget/custom_text_field.dart';
import 'package:my_first_app/widget/primarycolor.dart';
import 'package:my_first_app/widget/custom_contaner.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool ischecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(80),

              Image.asset(
                'assets/light.png',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),

              Gap(40),
              Text(
                "Get Started",
                style: GoogleFonts.fredoka(
                  textStyle: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Gap(5),
              Text(
                "Create an account to continue",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              Gap(20),
              CustomTextField(
                hintText: "Full Name",
                suffixIcon: Icons.person_2_outlined,
              ),
              Gap(10),
              CustomTextField(
                hintText: "Valid Email",
                suffixIcon: Icons.email_outlined,
              ),
              Gap(10),
              CustomTextField(
                hintText: "Full Number",
                suffixIcon: Icons.smartphone_outlined,
              ),
              Gap(10),
              CustomTextField(
                hintText: "Strong Password",
                suffixIcon: Icons.visibility_off_outlined,
              ),

              Gap(10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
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
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(text: "I agree to the "),
                            TextSpan(
                              text: "Terms of Service ",
                              style: TextStyle(color: primarycolor),
                            ),
                            TextSpan(text: "and "),
                            TextSpan(
                              text: "Conditions",
                              style: TextStyle(color: primarycolor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Gap(40),

              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomePage()),
                  );
                },
                child: CustomContaner(text: "Sign Up"),
              ),

              Gap(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("already have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => Login()),
                      );
                    },
                    child: Text(
                      " Login",
                      style: TextStyle(color: primarycolor),
                    ),
                  ),
                ],
              ),

              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}
