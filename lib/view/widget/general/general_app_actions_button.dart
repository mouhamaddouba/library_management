import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../util/constants/const_colors.dart';

class GeneralAppActionsButton extends StatelessWidget {
  const GeneralAppActionsButton({
    Key? key,
    required this.title,
    required this.onTap,
    this.width,
    this.color,
    this.titleColor,
    this.showShadow = false,
    this.isOutLine = false,
  }) : super(key: key);
  final String title;
  final VoidCallback onTap;
  final double? width;
  final Color? color;
  final Color? titleColor;
  final bool showShadow;
  final bool isOutLine;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 610.w,
      decoration: BoxDecoration(
          border: isOutLine
              ? Border.all(
                  color: color ?? Theme.of(context).focusColor,
                  width: 3,
                )
              : null,
          color: isOutLine
              ? Theme.of(context).cardColor
              : color ?? Theme.of(context).focusColor,
          borderRadius: BorderRadius.circular(8),
          boxShadow: showShadow
              ? const [
                  BoxShadow(
                    offset: Offset(0, 6),
                    blurRadius: 20,
                  )
                ]
              : []),
      child: Material(
        borderRadius: BorderRadius.circular(8),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 18.h,
              ),
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyText1?.copyWith(
                      color: isOutLine
                          ? color ?? Theme.of(context).focusColor
                          : titleColor ?? kWhiteColor,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
