import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecondaryAppBar extends StatelessWidget {
  const SecondaryAppBar({required this.child, Key? key, required this.title})
      : super(key: key);
  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: Get.back,
              ),
              SizedBox(
                width: 5.w,
              ),
              Text(
                title,
                style: Theme.of(context).textTheme.headline4,
              ),
            ],
          ),
        ),
        child,
      ],
    );
  }
}
