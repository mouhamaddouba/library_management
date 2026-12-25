import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/map_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/map/widget/libraries_search_field.dart';

class MapScreenHeader extends StatelessWidget {
  const MapScreenHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).scaffoldBackgroundColor,
            Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
            Theme.of(context).scaffoldBackgroundColor.withOpacity(0.4),
            Theme.of(context).scaffoldBackgroundColor.withOpacity(0),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            GetBuilder<MapController>(
              init: MapController(),
              tag: kMapControllerTag,
              builder: (controller) {
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_rounded),
                        onPressed: Get.back,
                      ),
                      Text(
                        locale.tr(controller.searchMode == SearchMode.library
                            ? 'find_libraries'
                            : 'find_books'),
                        style: Theme.of(context).textTheme.headline4,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: controller.changeSearchMode,
                        icon: Icon(
                          Icons.settings,
                          color: Theme.of(context).primaryColor,
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
            const LibrariesSearchField(),
          ],
        ),
      ),
    );
  }
}
