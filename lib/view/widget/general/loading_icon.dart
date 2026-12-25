import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';

import '../../../util/constants/const_assets.dart';

class LoadingIcon extends StatelessWidget {
  const LoadingIcon({this.isLoading = false, Key? key}) : super(key: key);

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          color: isLoading
              ? Theme.of(context).primaryColor
              : Theme.of(context).cardColor,
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
        ),
        AnimatedPositioned(
          duration: const Duration(milliseconds: 500),
          left: isLoading ? 161.w : 207.w,
          top: isLoading ? 350.h : 100.h,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            constraints: BoxConstraints(
              maxHeight: isLoading ? 48.h : 192.h,
            ),
            child: isLoading
                ? Lottie.asset(kLottieFilePath + kLoadingLottie)
                : SvgPicture.asset(
                    kAppLogoVector,
                    color: isLoading ? Theme.of(context).cardColor : null,
                  ),
          ),
        ),
      ],
    );
  }
}
