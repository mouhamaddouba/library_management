import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import 'package:library_management/view/book_details/widget/reviews_list_builder.dart';
import '../../../util/motion/reveal.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/price_text.dart';
import '../../widget/general/segmented_switch.dart';

enum BookDetailsViewType { details, review }

class DetailsReviewAndReviewWidget extends StatefulWidget {
  const DetailsReviewAndReviewWidget({super.key, required this.bookDetails});

  final SingleBook bookDetails;

  @override
  State<DetailsReviewAndReviewWidget> createState() =>
      _DetailsReviewAndReviewWidgetState();
}

class _DetailsReviewAndReviewWidgetState
    extends State<DetailsReviewAndReviewWidget> {
  BookDetailsViewType detailsViewType = BookDetailsViewType.details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Reveal(
            delay: const Duration(milliseconds: 300),
            child: SegmentedSwitch(
              labels: [locale.tr('details'), locale.tr('reviews')],
              selected: detailsViewType.index,
              onChanged: (i) => setState(
                () => detailsViewType = BookDetailsViewType.values[i],
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SmoothSwitcher(
          child: detailsViewType == BookDetailsViewType.details
              ? _Details(
                  key: const ValueKey('details'),
                  book: widget.bookDetails,
                )
              : ReviewsListBuilder(
                  key: const ValueKey('reviews'),
                  book: widget.bookDetails,
                ),
        ),
      ],
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({super.key, required this.book});

  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final published = book.publishedDate;
    final code = context.locale.languageCode;
    final date = published.month == 1 && published.day == 1
        ? locale.DateFormat.y(code).format(published)
        : locale.DateFormat.yMMMMd(code).format(published);
    Widget row(IconData icon, String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 19, color: p.inkSoft),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: context.text.bodyMedium?.copyWith(color: p.inkSoft),
            ),
          ),
          Text(value, style: context.text.titleSmall),
        ],
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(
            child: Text(
              book.description,
              style: context.text.bodyLarge?.copyWith(height: 1.75),
            ),
          ),
          const SizedBox(height: 20),
          Reveal(
            index: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: p.line),
              ),
              child: Column(
                children: [
                  row(Icons.event_note_rounded, locale.tr('published'), date),
                  Divider(color: p.line, height: 1),
                  row(
                    book.ebook
                        ? Icons.tablet_android_rounded
                        : Icons.menu_book_rounded,
                    locale.tr('format'),
                    locale.tr(book.ebook ? 'ebook' : 'printed'),
                  ),
                  Divider(color: p.line, height: 1),
                  row(
                    Icons.schedule_rounded,
                    locale.tr('borrow_book'),
                    formatPrice(book.priceForBorrow),
                  ),
                  Divider(color: p.line, height: 1),
                  row(
                    book.ebook
                        ? Icons.download_rounded
                        : Icons.shopping_bag_outlined,
                    locale.tr(book.ebook ? 'download_pdf' : 'buy_short'),
                    formatPrice(book.ebook ? book.eBookPrice : book.price),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
