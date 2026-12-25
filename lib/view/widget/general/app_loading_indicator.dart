import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/util/constants/const_assets.dart';
import 'package:lottie/lottie.dart';

class AppLoadingIndicator extends StatefulWidget {
  const AppLoadingIndicator({Key? key}) : super(key: key);

  @override
  State<AppLoadingIndicator> createState() => _AppLoadingIndicatorState();
}

class _AppLoadingIndicatorState extends State<AppLoadingIndicator> {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 100.w,
      ),
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Center(
          child: Lottie.asset(
            kLottieFilePath + kLoadingLottie,
          ),
        ),
      ),
    );
  }
}
