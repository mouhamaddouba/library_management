import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppLinearLoadingIndicator extends StatelessWidget {
  const AppLinearLoadingIndicator({
    Key? key,
    required this.value,
  }) : super(key: key);

  final double value;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(46),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 10.h,
        valueColor: AlwaysStoppedAnimation<Color>(
          Theme.of(context).cardColor,
        ),
        backgroundColor: Theme.of(context).cardColor.withOpacity(0.4),
      ),
    );
  }
}
