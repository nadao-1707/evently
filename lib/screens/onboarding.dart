// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:easy_localization/easy_localization.dart';
import 'package:evently/core/theme_provider.dart';
import 'package:evently/screens/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

class Onboarding extends StatefulWidget {
  static const String routeName = "onboarding";
  Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(context) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const Home()));
  }

  Widget _buildImage(String assetName) {
    return Image.asset('assets/images/$assetName', fit: BoxFit.contain);
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);

    TextStyle titleStyle() {
      return TextStyle(
        color: provider.colors.primary,
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      );
    }

    TextStyle bodyStyle() {
      return TextStyle(
        color: provider.colors.secondry,
        fontSize: 16.sp,
        fontWeight: FontWeight.w500,
      );
    }

    PageDecoration pageDecoration = PageDecoration(
      imageFlex: 3,
      bodyAlignment: Alignment.bottomLeft,
      bodyPadding: EdgeInsets.only(bottom: 16.h),
    );

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: provider.colors.background,
      allowImplicitScrolling: true,
      pages: [
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text('onboarding1_title'.tr(), style: titleStyle()),
          ),
          bodyWidget: Text(
            'onboarding1_body'.tr(),
            textAlign: TextAlign.start,
            style: bodyStyle(),
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                SizedBox(height: 16.h),
                Expanded(child: _buildImage('onboarding1.png')),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text('onboarding2_title'.tr(), style: titleStyle()),
          ),
          bodyWidget: Text(
            'onboarding2_body'.tr(),
            textAlign: TextAlign.start,
            style: bodyStyle(),
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                SizedBox(height: 16.h),
                _buildImage('onboarding2.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text('onboarding3_title'.tr(), style: titleStyle()),
          ),
          bodyWidget: Text(
            'onboarding3_body'.tr(),
            textAlign: TextAlign.start,
            style: bodyStyle(),
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                SizedBox(height: 16.h),
                _buildImage('onboarding3.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => _onIntroEnd(context),

      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      showSkipButton: true,
      skip: Text(""),
      back: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1.w),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.arrow_back, color: Color(0xff5669FF), size: 18.r),
      ),
      next: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1.w),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.arrow_forward, color: Color(0xff5669FF), size: 18.r),
      ),
      done: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1.w),
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.arrow_forward, color: Color(0xff5669FF), size: 18.r),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: EdgeInsets.all(16.r),
      controlsPadding: kIsWeb
          ? EdgeInsets.all(12.r)
          : EdgeInsets.fromLTRB(8.w, 4.h, 8.w, 4.h),
      dotsDecorator: DotsDecorator(
        activeColor: Color(0xff5669FF),
        size: Size(8.w, 8.h),
        color: provider.colors.secondry,
        activeSize: Size(22.w, 8.h),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(26.r)),
        ),
      ),
      dotsContainerDecorator: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.r)),
        ),
      ),
    );
  }
}
