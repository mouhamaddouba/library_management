import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import '../../../../util/constants/const_assets.dart';
import '../../../../util/constants/const_colors.dart';
import '../../../control/map_controller.dart';
import '../../../util/constants/const_controller_tags.dart';

class LibrariesSearchField extends StatelessWidget {
  const LibrariesSearchField({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      child: Container(
        decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: kShadowColor,
                blurRadius: 17,
                offset: Offset(0, 5),
              ),
            ]),
        child: GetBuilder<MapController>(
          init: MapController(),
          tag: kMapControllerTag,
          builder: (controller) {
            return TextField(
              controller: controller.searchFieldController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Theme.of(context).hintColor,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Theme.of(context).hintColor,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Theme.of(context).errorColor,
                  ),
                ),
                hintText: locale.tr(
                  controller.searchMode == SearchMode.library
                      ? 'library_search_hint'
                      : 'book_search_hint',
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SvgPicture.asset(
                    kSVGIconsPath +
                        (controller.searchFieldController.text.isEmpty ||
                                controller.markers.isNotEmpty
                            ? kSearchIcon
                            : kWarningIcon),
                  ),
                ),
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                ),
              ),
              style: TextStyle(
                fontSize: 14.sp,
              ),
              onChanged: (text) => controller.filterCurrentLibraries(),
            );
          },
        ),
      ),
    );
  }
}
