import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../util/constants/const_assets.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem(
      {Key? key,
      required this.title,
      required this.svgIcon,
      required this.onTap})
      : super(key: key);

  final String title;
  final String svgIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 18.5.h),
            child: Row(
              children: [
                SvgPicture.asset(kSVGIconsPath + svgIcon),
                SizedBox(
                  width: 16.w,
                ),
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyText1,
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios_outlined,
                ),
              ],
            ),
          ),
        ),
        Divider(
          color: Theme.of(context).hintColor,
          indent: 20.w,
          endIndent: 20.w,
        ),
      ],
    );
  }
}
