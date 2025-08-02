// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:easy_localization/easy_localization.dart';
import 'package:evently/screens/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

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
    return Image.asset('assets/images/$assetName',fit: BoxFit.contain);
  }

  @override
  Widget build(BuildContext context) {
    PageDecoration pageDecoration = PageDecoration(
      imageFlex: 3,
      bodyAlignment: Alignment.bottomLeft,
      bodyPadding: EdgeInsets.only(bottom: 16.0),
    );
    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.white,
      allowImplicitScrolling: true,
      pages: [
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              'onboarding1_title'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          bodyWidget: Text(
            'onboarding1_body'.tr(),
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                const SizedBox(height: 16),
                Expanded(child: _buildImage('onboarding1.png')),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              'onboarding2_title'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          bodyWidget: Text(
            'onboarding2_body'.tr(),
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                const SizedBox(height: 16),
                _buildImage('onboarding2.png'),
              ],
            ),
          ),
          decoration: pageDecoration,
        ),
        PageViewModel(
          titleWidget: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              'onboarding3_title'.tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          bodyWidget: Text(
            'onboarding3_body'.tr(),
            textAlign: TextAlign.start,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          image: SafeArea(
            child: Column(
              children: [
                _buildImage("logo2.png"),
                const SizedBox(height: 16),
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
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, color: Color(0xff5669FF), size: 18),
      ),
      next: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.arrow_forward,
          color: Color(0xff5669FF),
          size: 18,
        ),
      ),
      done: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Color(0xff5669FF), width: 1),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.arrow_forward,
          color: Color(0xff5669FF),
          size: 18,
        ),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: kIsWeb
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        activeColor: Color(0xff5669FF),
        size: Size(8.0, 8.0),
        color: Color(0xFF1C1C1C),
        activeSize: Size(22, 8),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
