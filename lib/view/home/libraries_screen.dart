import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/home/widget/libraries/library_books_list.dart';
import 'package:library_management/view/map/map_screen.dart';
import 'package:library_management/view/screen/library_details_screen.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import '../../control/home_screens/libraries_controller.dart';

class LibrariesScreen extends StatelessWidget {
  const LibrariesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale.tr('libraries'),
                  style: Theme.of(context).textTheme.headline4,
                ),
                GetBuilder<LibrariesController>(
                  init: LibrariesController(),
                  tag: kLibrariesControllerTag,
                  builder: (controller) {
                    return IconButton(
                      onPressed:
                          (!controller.loadingData && !controller.hasError)
                              ? () {
                                  Get.to(() => const MapScreen());
                                }
                              : null,
                      icon: const Icon(Icons.search),
                    );
                  },
                )
              ],
            ),
          ),
          Expanded(
            child: GetBuilder<LibrariesController>(
              init: LibrariesController(),
              tag: kUserControllerTag,
              builder: (controller) {
                if (controller.loadingData) {
                  return const AppLoadingIndicator();
                }
                if (controller.hasError) {
                  return LoadingErrorWidget(
                      onTap: controller.getAvailLibraries);
                }

                return ListView.builder(
                  itemCount: controller.libraries!.data.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.libraries!.data[index].name,
                                style: Theme.of(context).textTheme.headline5,
                              ),
                              TextButton(
                                onPressed: () => Get.to(
                                  () => LibraryDetailsScreen(
                                    library: controller.libraries!.data[index],
                                  ),
                                ),
                                child: Text(
                                  locale.tr('see_all'),
                                ),
                              )
                            ],
                          ),
                        ),
                        LibraryBooksList(
                          libraryBooks: controller.libraries!.data[index].books,
                          libraryID: controller.libraries!.data[index].id,
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
