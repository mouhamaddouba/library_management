import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';

class AddBookDateButton extends StatelessWidget {
  const AddBookDateButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey),
      ),
      child: GetBuilder<AddBookController>(
        init: AddBookController(),
        tag: kAddBookControllerTag,
        builder: (controller) {
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: controller.pickPublishDate,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    controller.publishDate == null
                        ? locale.tr('book_release_date')
                        : locale.DateFormat('yyyy-MM-dd')
                            .format(controller.publishDate!),
                    style: Theme.of(context).textTheme.bodyText1?.copyWith(
                          color: controller.publishDate == null
                              ? Theme.of(context).hintColor
                              : Theme.of(context).textTheme.bodyText1?.color,
                        ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Theme.of(context).hintColor,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
