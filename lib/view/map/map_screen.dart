import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import '../../control/map_controller.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/map/maps_support.dart';
import '../../util/motion/motion.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/pressable.dart';
import '../../util/theme/app_palette.dart';
import '../screen/library_details_screen.dart';
import '../widget/general/book_image_widget.dart';
import '../widget/general/general_back_button.dart';
import '../widget/general/glass.dart';
import '../widget/general/map_preview.dart';
import '../widget/general/price_text.dart';
import '../widget/general/segmented_switch.dart';
import 'widget/libraries_search_field.dart';

/// Map search: find libraries by name, or find which library has a book
/// and at what price. Results float as cards over the map.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = Get.put(
    MapController(),
    tag: kMapControllerTag,
  );
  final PageController _cards = PageController(viewportFraction: 0.82);

  @override
  void dispose() {
    _cards.dispose();
    Get.delete<MapController>(tag: kMapControllerTag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    LatLng initialPosition = const LatLng(36.2021, 37.1343);
    final libraries = mapController.librariesController.libraries?.data ?? [];
    if (libraries.isNotEmpty) {
      initialPosition = LatLng(libraries[0].lat, libraries[0].lng);
    }
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: GetBuilder<MapController>(
              tag: kMapControllerTag,
              builder: (controller) {
                if (!liveMapsSupported) {
                  return MapPreview(
                    seed: 7,
                    pins: controller.visibleLibraries.length,
                  );
                }
                return GoogleMap(
                  mapType: MapType.normal,
                  style: p.isDark ? kMapStyleDark : kMapStyleLight,
                  initialCameraPosition: CameraPosition(
                    target: initialPosition,
                    zoom: 12,
                  ),
                  markers: controller.markers,
                  onMapCreated: (googleMapController) {
                    if (!controller.mapCompleter.isCompleted) {
                      controller.mapCompleter.complete(googleMapController);
                    }
                  },
                  myLocationEnabled: controller.isMyLocationEnabled,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                );
              },
            ),
          ),
          // top panel
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: GetBuilder<MapController>(
                  tag: kMapControllerTag,
                  builder: (controller) {
                    return Glass(
                      radius: 30,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const GeneralBackButton(),
                              const SizedBox(width: 10),
                              Expanded(
                                child: AnimatedSwitcher(
                                  duration: Motion.standard,
                                  child: Text(
                                    locale.tr(
                                      controller.searchMode ==
                                              SearchMode.library
                                          ? 'find_libraries'
                                          : 'find_books',
                                    ),
                                    key: ValueKey(controller.searchMode),
                                    style: context.text.headlineSmall,
                                  ),
                                ),
                              ),
                              GlassIconButton(
                                icon: Icons.my_location_rounded,
                                tooltip: locale.tr('my_location'),
                                onTap: controller.getUserLocation,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const LibrariesSearchField(),
                          const SizedBox(height: 10),
                          SegmentedSwitch(
                            height: 42,
                            labels: [
                              locale.tr('libraries'),
                              locale.tr('books'),
                            ],
                            selected:
                                controller.searchMode == SearchMode.library
                                ? 0
                                : 1,
                            onChanged: (i) {
                              final wanted = i == 0
                                  ? SearchMode.library
                                  : SearchMode.book;
                              if (wanted != controller.searchMode) {
                                controller.changeSearchMode();
                              }
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          // result cards
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.paddingOf(context).bottom + 16,
            height: 118,
            child: GetBuilder<MapController>(
              tag: kMapControllerTag,
              builder: (controller) {
                final items = controller.visibleLibraries;
                return AnimatedSwitcher(
                  duration: Motion.calm,
                  switchInCurve: Motion.ease,
                  child: items.isEmpty
                      ? const SizedBox.shrink()
                      : PageView.builder(
                          key: ValueKey(
                            '${controller.searchMode}-${items.length}',
                          ),
                          controller: _cards,
                          itemCount: items.length,
                          onPageChanged: (i) =>
                              controller.animateCameraToPosition(
                                LatLng(items[i].lat, items[i].lng),
                              ),
                          itemBuilder: (context, i) {
                            final library = items[i];
                            final book = i < controller.visibleBooks.length
                                ? controller.visibleBooks[i]
                                : null;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                              ),
                              child: Pressable(
                                scale: 0.98,
                                onTap: () => AppNav.to(
                                  () => LibraryDetailsScreen(library: library),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: p.surface,
                                    borderRadius: BorderRadius.circular(26),
                                    boxShadow: p.softShadow,
                                  ),
                                  child: Row(
                                    children: [
                                      if (book != null)
                                        SizedBox(
                                          width: 60,
                                          child: BookImageWidget(
                                            url: book.cover,
                                            title: book.title,
                                            showText: false,
                                            radius: 6,
                                          ),
                                        )
                                      else
                                        Container(
                                          width: 60,
                                          height: 90,
                                          decoration: BoxDecoration(
                                            color: p.primarySoft,
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                          ),
                                          child: Icon(
                                            Icons.local_library_rounded,
                                            color: p.primary,
                                          ),
                                        ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              book?.title ?? library.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: context.text.titleMedium,
                                            ),
                                            Text(
                                              book != null
                                                  ? library.name
                                                  : library.description,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: context.text.bodySmall,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              book != null
                                                  ? formatPrice(book.price)
                                                  : locale.tr(
                                                      'books_count',
                                                      namedArgs: {
                                                        'count':
                                                            '${library.books.length}',
                                                      },
                                                    ),
                                              style: context.text.labelLarge
                                                  ?.copyWith(color: p.primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
