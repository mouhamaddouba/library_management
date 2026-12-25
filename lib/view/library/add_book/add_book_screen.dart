import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/library/add_book/widget/add_book_date_button.dart';
import 'package:library_management/view/library/add_book/widget/select_author_dropdown.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import 'package:library_management/view/widget/general/secondary_appbar.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'widget/add_book_field.dart';

class LibrarianAddBookScreen extends StatelessWidget {
  const LibrarianAddBookScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: SecondaryAppBar(
            title: locale.tr('add_new_book'),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: DottedBorder(
                      borderType: BorderType.RRect,
                      radius: const Radius.circular(14),
                      dashPattern: const [10],
                      child: Container(
                          width: size.width,
                          height: 193.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: GetBuilder<AddBookController>(
                            init: AddBookController(),
                            tag: kAddBookControllerTag,
                            builder: (controller) {
                              return InkWell(
                                onTap: controller.pickFile,
                                borderRadius: BorderRadius.circular(14),
                                child: controller.bookCoverFile != null
                                    ? Image.file(controller.bookCoverFile!)
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.image_outlined,
                                            size: 35,
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Text(
                                            locale.tr('upload_book_cover'),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyText1,
                                          ),
                                        ],
                                      ),
                              );
                            },
                          )),
                    ),
                  ),
                  const AddBookField(
                    type: AddBookFieldType.name,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: const AddBookField(
                      type: AddBookFieldType.nameAr,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: const AddBookDateButton(),
                  ),
                  for (int i = 2; i < AddBookFieldType.values.length; i++)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: AddBookField(
                        type: AddBookFieldType.values[i],
                        height: (AddBookFieldType.values[i] ==
                                    AddBookFieldType.description ||
                                AddBookFieldType.values[i] ==
                                    AddBookFieldType.descriptionAr)
                            ? 108.h
                            : null,
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: const SelectAuthorDropDown(),
                  ),
                  DottedBorder(
                    borderType: BorderType.RRect,
                    radius: const Radius.circular(14),
                    dashPattern: const [10],
                    child: Container(
                      width: size.width,
                      height: 150.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: GetBuilder<AddBookController>(
                        init: AddBookController(),
                        tag: kAddBookControllerTag,
                        builder: (controller) {
                          return InkWell(
                            onTap: () => controller.pickFile(pickPdf: true),
                            borderRadius: BorderRadius.circular(14),
                            child: controller.bookPdfFile != null
                                ? const Icon(
                                    Icons.file_copy_rounded,
                                    color: Colors.green,
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.file_copy,
                                        size: 35,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        locale.tr('upload_book_file'),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyText1,
                                      ),
                                    ],
                                  ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.h),
                    child: GetBuilder<AddBookController>(
                      init: AddBookController(),
                      tag: kAddBookControllerTag,
                      builder: (controller) {
                        if (controller.loadingData) {
                          return const AppLoadingIndicator();
                        }
                        return GeneralAppActionsButton(
                            title: locale.tr('add'),
                            onTap: () => controller.uploadBook());
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
