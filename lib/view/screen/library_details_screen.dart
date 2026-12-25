import 'package:library_management/util/ui/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/libraries_model.dart';
import 'package:library_management/view/book_details/book_details_screen.dart';
import '../../util/make_marker.dart';
import '../../util/map/maps_support.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/pressable.dart';
import '../../util/motion/reveal.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/book_image_widget.dart';
import '../widget/general/map_preview.dart';
import '../widget/general/price_text.dart';
import '../widget/general/secondary_appbar.dart';

class LibraryDetailsScreen extends StatefulWidget {
  const LibraryDetailsScreen({super.key, required this.library});
  final SingleLibrary library;

  @override
  State<LibraryDetailsScreen> createState() => _LibraryDetailsScreenState();
}

class _LibraryDetailsScreenState extends State<LibraryDetailsScreen> {
  Set<Marker> markers = {};
  late LatLng libraryPosition;

  Future<void> getMarker() async {
    MarkersManager markersManager = MarkersManager();
    await markersManager.initMarkers();
    BitmapDescriptor markerIcon = await markersManager.getBitmapMarker(
      markerTitle: widget.library.name,
      highlighted: true,
    );
    if (!mounted) return;
    setState(() {
      markers = {
        Marker(
          markerId: MarkerId(widget.library.id),
          icon: markerIcon,
          position: libraryPosition,
        ),
      };
    });
  }

  @override
  void initState() {
    libraryPosition = LatLng(widget.library.lat, widget.library.lng);
    if (liveMapsSupported) {
      WidgetsBinding.instance.addPostFrameCallback((_) => getMarker());
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final books = widget.library.books;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: SecondaryAppBar(
                title: widget.library.name,
                subtitle: locale.tr(
                  'books_count',
                  namedArgs: {'count': '${books.length}'},
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Reveal(
                        index: 1,
                        child: Text(
                          widget.library.description,
                          style: context.text.bodyMedium?.copyWith(
                            color: p.inkSoft,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Reveal(
                        index: 2,
                        child: Container(
                          height: 170,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: p.isDark ? null : p.softShadow,
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: liveMapsSupported
                              ? GoogleMap(
                                  liteModeEnabled: true,
                                  style: p.isDark
                                      ? kMapStyleDark
                                      : kMapStyleLight,
                                  initialCameraPosition: CameraPosition(
                                    target: libraryPosition,
                                    zoom: 14.5,
                                  ),
                                  markers: markers,
                                  zoomControlsEnabled: false,
                                  myLocationButtonEnabled: false,
                                )
                              : MapPreview(
                                  seed: widget.library.id.hashCode,
                                  pins: 1,
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        locale.tr('books'),
                        style: context.text.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                18,
                0,
                18,
                MediaQuery.paddingOf(context).bottom + 24,
              ),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.48,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 14,
                ),
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];
                  final tag = widget.library.id + book.id;
                  return Reveal(
                    index: index,
                    child: Pressable(
                      onTap: () => AppNav.to(
                        () => BookDetailsScreen(
                          book: book,
                          libraryID: widget.library.id,
                          heroTag: tag,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Hero(
                            tag: tag,
                            child: BookImageWidget(
                              url: book.cover,
                              title: book.title,
                              radius: 8,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            book.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelLarge?.copyWith(
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            formatPrice(book.price),
                            style: context.text.labelMedium?.copyWith(
                              color: p.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
