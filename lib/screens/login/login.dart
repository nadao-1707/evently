import 'package:easy_localization/easy_localization.dart';
import 'package:evently/base.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/firebase/user_provider.dart';
import 'package:evently/screens/home_screen.dart';
import 'package:evently/screens/login/login_view_model.dart';
import 'package:evently/screens/sign_up/sign_up.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  static const String routeName = "login";
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends BaseView<Login,LoginViewModel>implements LoginConnector {

  bool hideText = true;
  List<bool> selected = [true, false];

  var formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    viewModel.connector = this;
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  onFail(String message) {
    return ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  onSuccess() {
    var userProvider = Provider.of<UserProvider>(context, listen: false);
    userProvider.initUser();
    Navigator.pushNamedAndRemoveUntil(
      context,
      Home.routeName,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => viewModel,
      child: Scaffold(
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
                        ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              viewModel.signIn(
                                emailController.text,
                                passwordController.text,
                              );
                            }
                          },
                          child: Text("Login"),
                        ),
                      ],
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: "Don't Have Account ? "),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              goToSignUp();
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
                      Text("Or", style: TextStyle(color: lightColors.primary)),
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
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        lightColors.background,
                      ),
                      side: WidgetStatePropertyAll(
                        BorderSide(color: lightColors.primary),
                      ),
                    ),
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/google_logo.png"),
                        SizedBox(width: 10),
                        Text(
                          "Login With Google",
                          style: TextStyle(color: lightColors.primary),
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
      ),
    );
  }
  
  @override
  LoginViewModel initViewModel() {
    return LoginViewModel();
  }
  
  @override
  goToSignUp() {
    Navigator.pushNamed(context, SignUp.routeName);
  }
}
