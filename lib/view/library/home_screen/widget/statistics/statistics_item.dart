import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StatisticsItem extends StatelessWidget {
  const StatisticsItem({
    Key? key,
    required this.svgIcon,
    required this.title,
    required this.value,
  }) : super(key: key);
  final String svgIcon;
  final String title;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          svgIcon,
          color: Theme.of(context).primaryColor,
          width: 30.w,
        ),
        SizedBox(
          height: 10.h,
        ),
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.headline4,
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyText1,
        ),
      ],
    );
  }
}
