import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_prefs_keys.dart';
import 'package:library_management/view/widget/general/book_image_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../control/global/user_controller.dart';
import '../../../../model/books_model.dart';
import '../../../../util/constants/const_controller_tags.dart';
import '../../../pdf_viewer_screen.dart';
import '../../../widget/general/app_linear_loading_indicator.dart';
import '../../../widget/general/general_app_actions_button.dart';

class ContinueReadScreenHeader extends StatefulWidget {
  const ContinueReadScreenHeader({Key? key}) : super(key: key);

  @override
  State<ContinueReadScreenHeader> createState() =>
      _ContinueReadScreenHeaderState();
}

class _ContinueReadScreenHeaderState extends State<ContinueReadScreenHeader> {
  final UserController userController = Get.find(tag: kUserControllerTag);
  SingleBook? book;

  Future checkLastSavedBook() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String? lastReadBook = preferences.getString(kLastOpenedBookKey);
    if (lastReadBook != null) {
      setState(() {
        book = SingleBook.fromJson(jsonDecode(lastReadBook));
      });
    }
  }

  @override
  void initState() {
    checkLastSavedBook();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (book != null) {
      return Container(
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(40),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: 55.h,
            bottom: 60.h,
            left: 20.w,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${locale.tr('hi')} ${userController.userData?.user.firstName.capitalizeFirst}!',
                style: Theme.of(context).textTheme.headline4?.copyWith(
                      color: Theme.of(context).cardColor,
                    ),
              ),
              Text(
                locale.tr('wanna_continue_read'),
                style: Theme.of(context).textTheme.bodyText2?.copyWith(
                      color: Theme.of(context).cardColor,
                    ),
              ),
              SizedBox(
                height: 20.h,
              ),
              Row(
                children: [
                  SizedBox(
                    width: 143.w,
                    child: BookImageWidget(
                      url: book!.cover,
                    ),
                  ),
                  Expanded(
                      child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book!.title,
                          style:
                              Theme.of(context).textTheme.headline4?.copyWith(
                                    color: Theme.of(context).cardColor,
                                  ),
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 1.0),
                          child: Obx(() {
                            return Text(
                              '${locale.tr('read')} ${(book!.readPercentage.value * 100).floor()}%',
                              style: Theme.of(context)
                                  .textTheme
                                  .headline4
                                  ?.copyWith(
                                    fontSize: 10.sp,
                                    color: Theme.of(context).cardColor,
                                  ),
                            );
                          }),
                        ),
                        Obx(() {
                          return AppLinearLoadingIndicator(
                              value: book!.readPercentage.value);
                        }),
                        SizedBox(
                          height: 17.h,
                        ),
                        GeneralAppActionsButton(
                          onTap: () => Get.to(() => PdfViewerScreen(
                                book: book!,
                              )),
                          title: locale.tr('continue_reading'),
                          color: Theme.of(context).cardColor,
                          titleColor:
                              Theme.of(context).textTheme.headline1?.color,
                        ),
                      ],
                    ),
                  ))
                ],
              )
            ],
          ),
        ),
      );
    }

    return SafeArea(
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10),
            child: Text(
              '${locale.tr('hi')} ${userController.userData?.user.firstName.capitalizeFirst}!',
              style: Theme.of(context).textTheme.headline4?.copyWith(),
            ),
          ),
        ],
      ),
    );
  }
}
