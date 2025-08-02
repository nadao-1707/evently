import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/theming.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUp extends StatefulWidget {
  static const String routeName = "sign_up";
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  var formKey = GlobalKey<FormState>();

  bool hideText = true;

  List<bool> selected = [true, false];

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: lightColors.background,
        centerTitle: true,
        title: Text(
          "Register",
          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w400),
        ),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24.h,
              children: [
                Image.asset("assets/images/Logo.png"),
                Form(
                  key: formKey,
                  child: Column(
                    spacing: 16.h,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Name",
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      TextFormField(
                        controller: emailController,
                        validator: (value) {
                          final RegExp emailRegex = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          );
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          } else if (!emailRegex.hasMatch(value)) {
                            return "Enter a valied Email";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          hintText: "Email",
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                      TextFormField(
                        controller: passwordController,
                        validator: (value) {
                          final RegExp passwordRegex = RegExp(
                            r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[\W_]).{8,}$',
                          );
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          } else if (!passwordRegex.hasMatch(value)) {
                            return "Invalied password";
                          }
                          return null;
                        },
                        obscureText: hideText,
                        decoration: InputDecoration(
                          hintText: "Password",
                          prefixIcon: Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hideText
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              hideText = !hideText;
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                      TextFormField(
                        controller: rePasswordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "This field is required";
                          } else if (value != passwordController.text) {
                            return "Password does not match";
                          }
                          return null;
                        },
                        obscureText: hideText,
                        decoration: InputDecoration(
                          hintText: "Re Password",
                          prefixIcon: Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hideText
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              hideText = !hideText;
                              setState(() {});
                            },
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          formKey.currentState!.validate();
                        },
                        child: Text("Create Account"),
                      ),
                    ],
                  ),
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Already Have Account ? "),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pop(context);
                          },
                        text: "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: lightColors.primary,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                ToggleButtons(
                  isSelected: selected,
                  onPressed: (index) {
                    selected[index] = true;
                    if (index == 0) {
                      context.setLocale(Locale('en'));
                      selected[1] = false;
                    } else {
                      context.setLocale(Locale('ar'));
                      selected[0] = false;
                    }
                    setState(() {});
                  },
                  children: [
                    Image.asset("assets/icons/en.png", fit: BoxFit.cover),
                    Image.asset("assets/icons/ar.png", fit: BoxFit.cover),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
