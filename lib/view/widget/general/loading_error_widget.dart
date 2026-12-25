import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

import 'general_app_actions_button.dart';

class LoadingErrorWidget extends StatelessWidget {
  const LoadingErrorWidget(
      {Key? key, this.message = 'حصل خطأ', required this.onTap})
      : super(key: key);
  final String message;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            style: Theme.of(context).textTheme.headline4,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 25.0,
              horizontal: 20.h,
            ),
            child: GeneralAppActionsButton(
              title: locale.tr('retry'),
              onTap: onTap,
            ),
          ),
        ],
      ),
    );
  }
}
