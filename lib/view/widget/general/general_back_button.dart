import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class GeneralBackButton extends StatelessWidget {
  const GeneralBackButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 4),
        child: Align(
          alignment: Alignment.topLeft,
          child: Container(
            height: 48.w,
            width: 48.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).cardColor,
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(200),
              child: InkWell(
                borderRadius: BorderRadius.circular(200),
                onTap: () => Get.back(),
                child: const Icon(Icons.arrow_back),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
