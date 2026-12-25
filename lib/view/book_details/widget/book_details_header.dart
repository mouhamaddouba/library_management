import 'dart:ui';
import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/widget/book_read_progress.dart';
import 'package:library_management/view/book_details/widget/book_specs_widget.dart';
import 'package:library_management/view/screen/about_author/about_author_screen.dart';
import 'package:get/get.dart';
import '../../../util/motion/page_transition.dart';
import '../../../util/motion/pressable.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/author_avatar.dart';
import '../../widget/general/book_image_widget.dart';
import '../../widget/general/general_back_button.dart';

/// Top of the book page: the cover over a soft blurred copy of itself,
/// the title in the book serif, the author and three key facts.
class BookDetailsHeader extends StatelessWidget {
  const BookDetailsHeader({
    super.key,
    required this.book,
    this.libraryID = '',
    required this.heroTag,
  });

  final SingleBook book;
  final String libraryID;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final width = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        // blurred backdrop
        Positioned.fill(
          bottom: 120,
          child: ClipRect(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: Transform.scale(
                scale: 1.4,
                child: BookImageWidget(
                  url: book.cover,
                  title: book.title,
                  showText: false,
                  radius: 0,
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  p.paper.withValues(alpha: 0.25),
                  p.paper.withValues(alpha: 0.75),
                  p.paper,
                ],
                stops: const [0, 0.5, 0.78],
              ),
            ),
          ),
        ),
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
                child: Row(children: [GeneralBackButton()]),
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: width * 0.42,
                child: Hero(
                  tag: heroTag,
                  child: BookImageWidget(
                    url: book.cover,
                    title: book.title,
                    author: book.author.name,
                    elevated: true,
                    radius: 12,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Reveal(
                delay: const Duration(milliseconds: 120),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Text(
                    book.title,
                    textAlign: TextAlign.center,
                    style: context.text.headlineMedium,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Reveal(
                delay: const Duration(milliseconds: 180),
                child: Pressable(
                  onTap: () =>
                      AppNav.to(() => AboutAuthorScreen(author: book.author)),
                  child: Container(
                    padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 14, 4),
                    decoration: BoxDecoration(
                      color: p.surface.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: p.line),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Hero(
                          tag: 'author-${book.author.id}',
                          child: AuthorAvatar(
                            url: book.author.picture,
                            name: book.author.name,
                            size: 28,
                            ring: false,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "${locale.tr('by')} ${book.author.name}",
                          style: context.text.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Reveal(
                delay: const Duration(milliseconds: 240),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: BookSpecsWidget(
                          icon: Icons.star_rounded,
                          title: locale.tr('rate'),
                          body: book.rating == 0
                              ? '—'
                              : book.rating.toStringAsFixed(1),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: BookSpecsWidget(
                          icon: Icons.layers_outlined,
                          title: locale.tr('copies'),
                          body: book.ebook ? '∞' : book.copies.toString(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: BookSpecsWidget(
                          icon: Icons.history_edu_rounded,
                          title: locale.tr('published'),
                          body: book.publishedDate.year.toString(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Obx(() {
                if (book.isOwned!.value && book.ebook) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                    child: BookReadProgress(book: book),
                  );
                }
                return const SizedBox.shrink();
              }),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ],
    );
  }
}
