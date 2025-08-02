import 'dart:ui';

import 'package:evently/core/colors/main_colors.dart';

class DarkColors extends MainColors{
  @override
  Color get background => const Color(0xff101127);

  @override
  Color get fields => const Color(0xffF4EBDC);

  @override
  Color get primary => const Color(0xff5669FF);

  @override
  Color get secondry => const Color(0xffF4EBDC);

  @override
  Color get warning => const Color(0xffFF5659);
  
  @override
  Color get buttons => const Color(0xffFFFFFF);
}