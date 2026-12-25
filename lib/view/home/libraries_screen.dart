import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/home_screens/libraries_controller.dart';
import 'package:library_management/view/home/widget/libraries/library_books_list.dart';
import 'package:library_management/view/map/map_screen.dart';
import 'package:library_management/view/screen/library_details_screen.dart';
import '../../model/libraries_model.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/motion/page_transition.dart';
import '../../util/motion/pressable.dart';
import '../../util/motion/reveal.dart';
import '../../util/motion/skeleton.dart';
import '../../util/motion/smooth_switcher.dart';
import '../../util/theme/app_palette.dart';
import '../widget/general/loading_error_widget.dart';
import '../widget/general/map_preview.dart';
import '../widget/general/no_data_widget.dart';

class LibrariesScreen extends StatelessWidget {
  const LibrariesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<LibrariesController>(
      init: LibrariesController(),
      tag: kLibrariesControllerTag,
      builder: (controller) {
        final libraries = controller.libraries?.data ?? <SingleLibrary>[];
        final ready = !controller.loadingData && !controller.hasError;
        Widget body;
        if (controller.loadingData && libraries.isEmpty) {
          body = Column(
            key: const ValueKey('loading'),
            children: List.generate(
              2,
              (_) => const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Skeleton(height: 300, radius: 28),
              ),
            ),
          );
        } else if (controller.hasError && libraries.isEmpty) {
          body = LoadingErrorWidget(onTap: controller.getAvailLibraries);
        } else if (libraries.isEmpty) {
          body = const NoDataWidget(icon: Icons.local_library_outlined);
        } else {
          body = Column(
            key: const ValueKey('content'),
            children: [
              for (var i = 0; i < libraries.length; i++)
                Reveal(
                  index: i + 1,
                  child: _LibraryCard(library: libraries[i]),
                ),
            ],
          );
        }

        return RefreshIndicator(
          color: p.primary,
          backgroundColor: p.surface,
          onRefresh: controller.getAvailLibraries,
          child: ListView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top + 14,
              bottom: MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Reveal(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locale.tr('libraries'),
                        style: context.text.headlineMedium,
                      ),
                      Text(
                        locale.tr('libraries_subtitle'),
                        style: context.text.bodyMedium?.copyWith(
                          color: p.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Reveal(
                  index: 1,
                  child: _MapEntry(
                    libraries: libraries,
                    onTap: ready
                        ? () => AppNav.to(() => const MapScreen())
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SmoothSwitcher(child: body),
            ],
          ),
        );
      },
    );
  }
}

/// Card that opens the map search, showing a small drawn map with pins.
class _MapEntry extends StatelessWidget {
  const _MapEntry({required this.libraries, required this.onTap});

  final List<SingleLibrary> libraries;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: p.isDark ? null : p.softShadow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Stack(
            children: [
              Positioned.fill(child: MapPreview(seed: libraries.length)),
              PositionedDirectional(
                start: 16,
                end: 16,
                bottom: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: p.surface.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, color: p.primary, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          locale.tr('find_on_map'),
                          style: context.text.labelLarge,
                        ),
                      ),
                      Icon(Icons.map_outlined, color: p.inkSoft, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LibraryCard extends StatelessWidget {
  const _LibraryCard({required this.library});

  final SingleLibrary library;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
      child: Container(
        padding: const EdgeInsets.only(top: 18, bottom: 16),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: p.isDark ? null : p.softShadow,
          border: p.isDark ? Border.all(color: p.line) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 0, 10, 0),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: p.primarySoft,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.local_library_rounded,
                      color: p.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          library.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleMedium,
                        ),
                        Text(
                          locale.tr(
                            'books_count',
                            namedArgs: {'count': '${library.books.length}'},
                          ),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        AppNav.to(() => LibraryDetailsScreen(library: library)),
                    child: Text(locale.tr('see_all')),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 10, 18, 14),
              child: Text(
                library.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodySmall?.copyWith(color: p.inkSoft),
              ),
            ),
            LibraryBooksList(
              libraryBooks: library.books,
              libraryID: library.id,
            ),
          ],
        ),
      ),
    );
  }
}
