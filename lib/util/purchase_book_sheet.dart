import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/model/books_model.dart';
import 'package:library_management/util/api/make_purchase.dart';
import '../control/home_screens/bookshelf_controller.dart';
import '../view/widget/general/app_sheet.dart';
import '../view/widget/general/book_image_widget.dart';
import '../view/widget/general/general_app_actions_button.dart';
import '../view/widget/general/price_text.dart';
import 'constants/const_controller_tags.dart';
import 'motion/motion.dart';
import 'motion/smooth_switcher.dart';
import 'show_toast.dart';
import 'theme/app_palette.dart';

enum PurchaseType { buy, borrow, pdfCopy }

/// Purchase sheet: a short summary of the book and the price, then a
/// success state that ticks itself in once the order is placed.
void showPurchaseSheet(SingleBook book, PurchaseType purchaseType) {
  showAppSheet(
    builder: (context) => _PurchaseSheet(book: book, type: purchaseType),
  );
}

class _PurchaseSheet extends StatefulWidget {
  const _PurchaseSheet({required this.book, required this.type});

  final SingleBook book;
  final PurchaseType type;

  @override
  State<_PurchaseSheet> createState() => _PurchaseSheetState();
}

class _PurchaseSheetState extends State<_PurchaseSheet> {
  bool paying = false;
  bool done = false;

  double get price => switch (widget.type) {
    PurchaseType.borrow => widget.book.priceForBorrow,
    PurchaseType.pdfCopy => widget.book.eBookPrice,
    PurchaseType.buy => widget.book.price,
  };

  String get actionKey => switch (widget.type) {
    PurchaseType.borrow => 'purchase_borrow',
    PurchaseType.pdfCopy => 'purchase_ebook',
    PurchaseType.buy => 'purchase_buy',
  };

  Future<void> _pay() async {
    setState(() => paying = true);
    final ok = await makePurchase(
      purchaseType: widget.type,
      purchasePrice: price,
      bookId: widget.book.id,
    );
    if (!mounted) return;
    if (!ok) {
      setState(() => paying = false);
      showAppToast(locale.tr('default_error_message'), tone: ToastTone.error);
      return;
    }
    widget.book.isOwned?.value = true;
    if (Get.isRegistered<BookshelfController>(tag: kBookshelfControllerTag)) {
      Get.find<BookshelfController>(
        tag: kBookshelfControllerTag,
      ).getOwnedBooks();
    }
    setState(() {
      paying = false;
      done = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final book = widget.book;
    return PopScope(
      canPop: !paying,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
        child: SmoothSwitcher(
          child: done
              ? Column(
                  key: const ValueKey('done'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 12),
                    const _SuccessTick(),
                    const SizedBox(height: 18),
                    Text(
                      locale.tr('enjoy_book'),
                      textAlign: TextAlign.center,
                      style: context.text.headlineSmall,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      locale.tr('enjoy_book_hint'),
                      textAlign: TextAlign.center,
                      style: context.text.bodyMedium?.copyWith(
                        color: p.inkSoft,
                      ),
                    ),
                    const SizedBox(height: 24),
                    GeneralAppActionsButton(
                      width: double.infinity,
                      title: locale.tr('ok'),
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ],
                )
              : Column(
                  key: const ValueKey('confirm'),
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      locale.tr(actionKey),
                      style: context.text.headlineSmall,
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: p.paper,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 58,
                            child: BookImageWidget(
                              url: book.cover,
                              title: book.title,
                              showText: false,
                              radius: 6,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  book.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.text.titleMedium,
                                ),
                                Text(
                                  book.author.name,
                                  style: context.text.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            locale.tr('book_cost'),
                            style: context.text.bodyMedium?.copyWith(
                              color: p.inkSoft,
                            ),
                          ),
                        ),
                        Text(
                          formatPrice(price),
                          style: context.text.headlineSmall?.copyWith(
                            color: p.primary,
                          ),
                        ),
                      ],
                    ),
                    if (widget.type == PurchaseType.borrow) ...[
                      const SizedBox(height: 6),
                      Text(
                        locale.tr('borrow_note'),
                        style: context.text.bodySmall,
                      ),
                    ],
                    const SizedBox(height: 22),
                    GeneralAppActionsButton(
                      title: locale.tr('pay_and_continue'),
                      loading: paying,
                      icon: Icons.lock_outline_rounded,
                      onTap: _pay,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Green disc whose check mark draws itself in.
class _SuccessTick extends StatelessWidget {
  const _SuccessTick();

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Motion.slow,
      curve: Motion.ease,
      builder: (context, t, _) => Transform.scale(
        scale: 0.7 + 0.3 * Motion.spring.transform(t),
        child: Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: p.primarySoft,
            shape: BoxShape.circle,
          ),
          child: CustomPaint(painter: _TickPainter(t, p.primary)),
        ),
      ),
    );
  }
}

class _TickPainter extends CustomPainter {
  _TickPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.3, size.height * 0.52)
      ..lineTo(size.width * 0.45, size.height * 0.66)
      ..lineTo(size.width * 0.72, size.height * 0.38);
    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * t);
    canvas.drawPath(
      drawn,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t;
}
