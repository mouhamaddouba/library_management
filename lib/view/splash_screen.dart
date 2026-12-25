import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:library_management/util/initial_screen_getter.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    initialScreenGetter();

    return Container(
      color: Theme.of(context).primaryColor,
      child: Center(
        child: SizedBox(
          width: 55.w,
          child: Lottie.asset(kLottieFilePath + kLoadingLottie),
        ),
      ),
    );
  }
}
