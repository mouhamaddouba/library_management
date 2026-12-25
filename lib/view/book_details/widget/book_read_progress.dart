import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../model/books_model.dart';
import '../../widget/general/app_linear_loading_indicator.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

class BookReadProgress extends StatelessWidget {
  const BookReadProgress({
    Key? key,
    required this.book,
  }) : super(key: key);
  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 55.w),
              child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: Obx(() {
                    return Text(
                      '${locale.tr('read')} ${(book.readPercentage.value * 100).floor()}%',
                      style: Theme.of(context).textTheme.caption?.copyWith(
                            color: Theme.of(context).cardColor,
                          ),
                    );
                  })),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 55.w, vertical: 5.h),
          child: Obx(() {
            return AppLinearLoadingIndicator(value: book.readPercentage.value);
          }),
        ),
      ],
    );
  }
}
