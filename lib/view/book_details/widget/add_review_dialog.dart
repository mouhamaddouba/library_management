import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/control/reviews_controller.dart';
import '../../../util/constants/const_controller_tags.dart';
import '../../../util/show_toast.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/app_sheet.dart';
import '../../widget/general/general_app_actions_button.dart';
import '../../widget/general/star_rating.dart';

/// Opens the review sheet: tap the stars, write a line, send.
Future<void> addReviewDialog(String bookId) {
  return showAppSheet(builder: (context) => _ReviewSheet(bookId: bookId));
}

class _ReviewSheet extends StatefulWidget {
  const _ReviewSheet({required this.bookId});

  final String bookId;

  @override
  State<_ReviewSheet> createState() => _ReviewSheetState();
}

class _ReviewSheetState extends State<_ReviewSheet> {
  final TextEditingController comment = TextEditingController();
  int rating = 4;
  bool sending = false;

  static const _feelings = [
    '',
    'review_1',
    'review_2',
    'review_3',
    'review_4',
    'review_5',
  ];

  @override
  void dispose() {
    comment.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => sending = true);
    final ReviewsController controller = Get.find(
      tag: kReviewsControllerTag + widget.bookId,
    );
    final ok = await controller.addReview(
      bookId: widget.bookId,
      comment: comment.text.trim(),
      rating: rating,
    );
    if (!mounted) return;
    setState(() => sending = false);
    if (ok) {
      Navigator.of(context).pop();
      showAppToast(locale.tr('review_thanks'), tone: ToastTone.success);
    } else {
      showAppToast(locale.tr('default_error_message'), tone: ToastTone.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SheetTitle(
            locale.tr('add_review'),
            subtitle: locale.tr('add_review_hint'),
          ),
          StarRatingInput(
            value: rating,
            onChanged: (v) => setState(() => rating = v),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              locale.tr(_feelings[rating]),
              key: ValueKey(rating),
              textAlign: TextAlign.center,
              style: context.text.labelLarge?.copyWith(color: p.accent),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: TextField(
              controller: comment,
              minLines: 3,
              maxLines: 5,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: locale.tr('your_review'),
                fillColor: p.paper,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GeneralAppActionsButton(
              title: locale.tr('send_review'),
              loading: sending,
              icon: Icons.send_rounded,
              onTap: _send,
            ),
          ),
        ],
      ),
    );
  }
}
