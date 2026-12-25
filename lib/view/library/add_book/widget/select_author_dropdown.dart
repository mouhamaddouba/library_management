import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/authors_controller.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/model/authors_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';
import '../../../../util/motion/motion.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/motion/reveal.dart';
import '../../../../util/motion/skeleton.dart';
import '../../../../util/motion/smooth_switcher.dart';
import '../../../../util/theme/app_palette.dart';
import '../../../widget/general/app_sheet.dart';
import '../../../widget/general/author_avatar.dart';
import '../../../widget/general/no_data_widget.dart';
import 'add_book_date_button.dart';

/// Author row of the add book form. Opens a sheet with every author.
class SelectAuthorDropDown extends StatelessWidget {
  const SelectAuthorDropDown({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddBookController>(
      init: AddBookController(),
      tag: kAddBookControllerTag,
      builder: (controller) {
        final author = controller.bookAuthor;
        return AddBookPickerTile(
          icon: Icons.person_outline_rounded,
          label: locale.tr('book_author'),
          value: author?.name,
          leading: author == null
              ? null
              : AuthorAvatar(
                  key: ValueKey(author.id),
                  url: author.picture,
                  name: author.name,
                  size: 30,
                  ring: false,
                ),
          onTap: () => _openAuthorsSheet(controller),
        );
      },
    );
  }

  void _openAuthorsSheet(AddBookController controller) {
    FocusManager.instance.primaryFocus?.unfocus();
    showAppSheet<void>(
      builder: (context) => _AuthorsSheet(
        selectedId: controller.bookAuthor?.id,
        onSelect: (author) {
          controller.selectAuthor(author);
          Navigator.of(context).maybePop();
        },
      ),
    );
  }
}

class _AuthorsSheet extends StatefulWidget {
  const _AuthorsSheet({required this.selectedId, required this.onSelect});

  final String? selectedId;
  final ValueChanged<SingleAuthor> onSelect;

  @override
  State<_AuthorsSheet> createState() => _AuthorsSheetState();
}

class _AuthorsSheetState extends State<_AuthorsSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final height = MediaQuery.sizeOf(context).height * 0.72;
    return SizedBox(
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetTitle(
            locale.tr('choose_author'),
            subtitle: locale.tr('choose_author_hint'),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: TextField(
              onChanged: (value) =>
                  setState(() => _query = value.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: locale.tr('search_authors'),
                prefixIcon: const Icon(Icons.search_rounded),
                fillColor: p.paper,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
          Expanded(
            child: GetBuilder<AuthorsController>(
              init: AuthorsController(),
              tag: kAuthorsControllerTag,
              builder: (authorsController) {
                final Widget child;
                if (authorsController.loadingData &&
                    authorsController.authors.isEmpty) {
                  child = ListView(
                    key: const ValueKey('loading'),
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    physics: const NeverScrollableScrollPhysics(),
                    children: List.generate(
                      6,
                      (_) => const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Skeleton(
                              width: 46,
                              height: 46,
                              shape: BoxShape.circle,
                            ),
                            SizedBox(width: 14),
                            Expanded(child: Skeleton(height: 14, radius: 7)),
                            SizedBox(width: 60),
                          ],
                        ),
                      ),
                    ),
                  );
                } else if (authorsController.hasError) {
                  child = LoadingErrorWidget(
                    key: const ValueKey('error'),
                    onTap: authorsController.getAuthors,
                  );
                } else {
                  final authors = _query.isEmpty
                      ? authorsController.authors
                      : authorsController.authors
                            .where((a) => a.name.toLowerCase().contains(_query))
                            .toList();
                  child = authors.isEmpty
                      ? NoDataWidget(
                          key: const ValueKey('empty'),
                          icon: Icons.person_search_rounded,
                          message: locale.tr('no_search_results'),
                        )
                      : ListView.builder(
                          key: ValueKey('list-$_query'),
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: authors.length,
                          itemBuilder: (context, index) => Reveal(
                            index: index,
                            offset: 12,
                            child: _AuthorRow(
                              author: authors[index],
                              selected: authors[index].id == widget.selectedId,
                              onTap: () => widget.onSelect(authors[index]),
                            ),
                          ),
                        );
                }
                return SmoothSwitcher(child: child);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthorRow extends StatelessWidget {
  const _AuthorRow({
    required this.author,
    required this.selected,
    required this.onTap,
  });

  final SingleAuthor author;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: AnimatedContainer(
        duration: Motion.standard,
        curve: Motion.ease,
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? p.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            AuthorAvatar(url: author.picture, name: author.name, size: 46),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    author.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleSmall,
                  ),
                  if (author.bio.isNotEmpty)
                    Text(
                      author.bio,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall,
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AnimatedScale(
              duration: Motion.calm,
              curve: Motion.spring,
              scale: selected ? 1 : 0,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: p.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_rounded, size: 16, color: p.onPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
