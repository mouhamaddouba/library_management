import 'package:library_management/util/ui/material.dart';
import 'package:flutter/rendering.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/view/library/home_screen/widget/librarian_books/librarian_books_list.dart';
import '../../../control/librarian/library_books_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/motion/motion.dart';
import '../../../util/motion/page_transition.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/general_app_actions_button.dart';
import '../add_book/add_book_screen.dart';
import 'widget/statistics/statistics_item.dart';

/// The shelves of the librarian's library: a search field, a grid of
/// covers and a floating pill to add a new book.
class LibrarianBooksScreen extends StatefulWidget {
  const LibrarianBooksScreen({super.key});

  @override
  State<LibrarianBooksScreen> createState() => _LibrarianBooksScreenState();
}

class _LibrarianBooksScreenState extends State<LibrarianBooksScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';
  bool _showAdd = true;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _onScroll(UserScrollNotification notification) {
    final direction = notification.direction;
    if (direction == ScrollDirection.reverse && _showAdd) {
      setState(() => _showAdd = false);
    } else if (direction == ScrollDirection.forward && !_showAdd) {
      setState(() => _showAdd = true);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return SafeArea(
      bottom: false,
      child: Stack(
        children: [
          NotificationListener<UserScrollNotification>(
            onNotification: _onScroll,
            child: RefreshIndicator(
              color: p.primary,
              backgroundColor: p.surface,
              onRefresh: () async {
                final LibraryBooksController controller = Get.find(
                  tag: kLibrarianBooksControllerTag,
                );
                await controller.getLibrarianBooks();
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  const SliverToBoxAdapter(child: _BooksHeader()),
                  SliverToBoxAdapter(
                    child: Reveal(
                      index: 1,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
                        child: TextField(
                          controller: _search,
                          onChanged: (value) =>
                              setState(() => _query = value.trim()),
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: locale.tr('search_my_books'),
                            prefixIcon: const Icon(Icons.search_rounded),
                            suffixIcon: AnimatedSwitcher(
                              duration: Motion.quick,
                              child: _query.isEmpty
                                  ? const SizedBox.shrink()
                                  : IconButton(
                                      key: const ValueKey('clear'),
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                      ),
                                      onPressed: () {
                                        _search.clear();
                                        setState(() => _query = '');
                                      },
                                    ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(color: p.line),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(color: p.line),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(28),
                              borderSide: BorderSide(
                                color: p.primary,
                                width: 1.4,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: LibrarianBooksList(query: _query)),
                  SliverToBoxAdapter(child: SizedBox(height: bottom + 96)),
                ],
              ),
            ),
          ),
          PositionedDirectional(
            end: 24,
            bottom: bottom + 14,
            child: AnimatedSlide(
              duration: Motion.calm,
              curve: Motion.softSpring,
              offset: _showAdd ? Offset.zero : const Offset(0, 1.8),
              child: AnimatedOpacity(
                duration: Motion.standard,
                opacity: _showAdd ? 1 : 0,
                child: Reveal(
                  delay: Motion.standard,
                  offset: 24,
                  child: GeneralAppActionsButton(
                    title: locale.tr('add_new_book'),
                    icon: Icons.add_rounded,
                    height: 52,
                    onTap: () =>
                        AppNav.to(() => const LibrarianAddBookScreen()),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BooksHeader extends StatelessWidget {
  const _BooksHeader();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GetBuilder<LibraryBooksController>(
      init: LibraryBooksController(),
      tag: kLibrarianBooksControllerTag,
      builder: (controller) {
        final books = controller.library?.books ?? const [];
        final copies = books.fold<int>(0, (sum, b) => sum + b.copies);
        return Reveal(
          offset: 10,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 18, 24, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(locale.tr('my_books'), style: context.text.headlineMedium),
                const SizedBox(height: 2),
                AnimatedSwitcher(
                  duration: Motion.standard,
                  child: Text(
                    controller.library == null
                        ? ' '
                        : locale.tr(
                            'books_summary',
                            namedArgs: {
                              'titles': formatLibrarianNumber(books.length),
                              'copies': formatLibrarianNumber(copies),
                            },
                          ),
                    key: ValueKey('${books.length}-$copies'),
                    style: context.text.bodyMedium?.copyWith(color: p.inkSoft),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
