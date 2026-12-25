import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../../control/map_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/theme/app_palette.dart';

class LibrariesSearchField extends StatelessWidget {
  const LibrariesSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<MapController>(
      tag: kMapControllerTag,
      builder: (controller) {
        return TextField(
          controller: controller.searchFieldController,
          onChanged: (_) => controller.filterCurrentLibraries(),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            isDense: true,
            fillColor: p.paper,
            hintText: locale.tr(
              controller.searchMode == SearchMode.library
                  ? 'library_search_hint'
                  : 'book_search_hint',
            ),
            prefixIcon: Icon(Icons.search_rounded, color: p.inkSoft),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        );
      },
    );
  }
}
