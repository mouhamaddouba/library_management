import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import 'package:library_management/util/purchase_book_sheet.dart';
import 'package:library_management/view/pdf_viewer_screen.dart';
import '../../../util/motion/page_transition.dart';
import '../../../util/motion/smooth_switcher.dart';
import '../../../util/show_toast.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/general_app_actions_button.dart';
import '../../widget/general/glass.dart';
import '../../widget/general/price_text.dart';

/// Floating action bar at the bottom of the book page.
///
/// Not owned: buy (or download the e-book) and borrow. Owned: continue
/// reading when the book has a file, otherwise a quiet "on your shelf".
class BookPurchaseButtons extends StatelessWidget {
  const BookPurchaseButtons({super.key, required this.book});

  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, bottom > 0 ? bottom : 14),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          boxShadow: p.softShadow,
        ),
        child: Glass(
          radius: 32,
          blur: 24,
          padding: const EdgeInsets.all(8),
          child: Obx(() {
            final owned = book.isOwned!.value;
            return SmoothSwitcher(
              child: owned ? _owned(context) : _notOwned(context),
            );
          }),
        ),
      ),
    );
  }

  Widget _notOwned(BuildContext context) {
    final canBuy = book.ebook || book.copies > 0;
    return Row(
      key: const ValueKey('buy'),
      children: [
        Expanded(
          child: GeneralAppActionsButton(
            isOutLine: true,
            onTap: () => showPurchaseSheet(book, PurchaseType.borrow),
            title: locale.tr('borrow_short'),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: GeneralAppActionsButton(
            onTap: canBuy
                ? () => showPurchaseSheet(
                    book,
                    book.ebook ? PurchaseType.pdfCopy : PurchaseType.buy,
                  )
                : null,
            title: canBuy
                ? (book.ebook
                      ? '${locale.tr('get_ebook')} · ${formatPrice(book.eBookPrice)}'
                      : '${locale.tr('buy_short')} · ${formatPrice(book.price)}')
                : locale.tr('out_of_stock'),
            icon: book.ebook
                ? Icons.download_rounded
                : Icons.shopping_bag_outlined,
          ),
        ),
      ],
    );
  }

  Widget _owned(BuildContext context) {
    if (book.pdfLink.isNotEmpty) {
      return GeneralAppActionsButton(
        key: const ValueKey('read'),
        width: double.infinity,
        onTap: () => AppNav.to(() => PdfViewerScreen(book: book)),
        title: locale.tr('continue_reading'),
        icon: Icons.menu_book_rounded,
      );
    }
    return GeneralAppActionsButton(
      key: const ValueKey('shelf'),
      width: double.infinity,
      isOutLine: true,
      onTap: () => showAppToast(locale.tr('pick_up_at_library')),
      title: locale.tr('on_your_shelf'),
      icon: Icons.check_circle_outline_rounded,
    );
  }
}
