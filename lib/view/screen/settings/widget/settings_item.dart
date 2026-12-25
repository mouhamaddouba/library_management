import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/util/constants/const_colors.dart';
import 'dark_mode_switch.dart';

class SettingsItem extends StatelessWidget {
  const SettingsItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.hasSwitch,
    this.onTap,
  }) : super(key: key);
  final IconData icon;
  final String title;
  final bool hasSwitch;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 20.w),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).cardColor,
            boxShadow: const [
              BoxShadow(
                blurRadius: 20,
                offset: Offset(0, 3),
                color: kShadowColor,
              ),
            ]),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 15,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 22.w,
                        height: 22.w,
                        child: Icon(
                          icon,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.subtitle1,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: hasSwitch
                        ? DarkModeSwitch()
                        : Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: Theme.of(context).textTheme.subtitle1?.color,
                          ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
