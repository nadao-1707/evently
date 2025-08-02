import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/screens/home_screen.dart';
import 'package:evently/screens/sign_up.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Login extends StatefulWidget {
  static const String routeName = "login";
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  var formKey = GlobalKey<FormState>();

  bool hideText = true;

  List<bool> selected = [true, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 24,
            children: [
              Image.asset("assets/images/Logo.png"),
              Form(
                key: formKey,
                child: Column(
                  spacing: 16,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "Email",
                        prefixIcon: Icon(Icons.email),
                      ),
                    ),
                    TextFormField(
                      obscureText: hideText,
                      decoration: InputDecoration(
                        hintText: "Password",
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hideText ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            hideText = !hideText;
                            setState(() {});
                          },
                        ),
                      ),
                    ),
                    Text(
                      "Forget Password?",
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: lightColors.primary,
                        fontStyle: FontStyle.italic,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    ElevatedButton(onPressed: () {
                      Navigator.pushReplacementNamed(context, Home.routeName);
                    }, child: Text("Login")),
                  ],
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: "Don't Have Account ? "),
                    TextSpan(
                      recognizer: TapGestureRecognizer() .. onTap=(){
                        Navigator.pushNamed(context, SignUp.routeName);
                      },
                      text: "Create Account",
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
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      indent: 26,
                      endIndent: 16,
                      color: lightColors.primary,
                      height: 1,
                    ),
                  ),
                  Text("Or",style: TextStyle(color: lightColors.primary),),
                  Expanded(
                    child: Divider(
                      indent: 16,
                      endIndent: 26,
                      color: lightColors.primary,
                      height: 1,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(lightColors.background),side: WidgetStatePropertyAll(BorderSide(color: lightColors.primary))),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/google_logo.png"),
                    SizedBox(width: 10,),
                    Text("Login With Google",style: TextStyle(color: lightColors.primary),),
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
    );
  }
}
