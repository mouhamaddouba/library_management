import 'package:library_management/util/ui/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/model/books_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../util/theme/app_palette.dart';
import '../../widget/general/app_linear_loading_indicator.dart';

class BookReadProgress extends StatefulWidget {
  const BookReadProgress({super.key, required this.book});
  final SingleBook book;

  @override
  State<BookReadProgress> createState() => _BookReadProgressState();
}

class _BookReadProgressState extends State<BookReadProgress> {
  SingleBook get book => widget.book;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      final saved = prefs.getDouble(book.id);
      if (saved != null) book.readPercentage.value = saved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final value = book.readPercentage.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bookmark_rounded,
                size: 16,
                color: context.palette.accent,
              ),
              const SizedBox(width: 6),
              Text(
                '${locale.tr('read')} ${(value * 100).floor()}%',
                style: context.text.labelMedium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          AppLinearLoadingIndicator(value: value),
        ],
      );
    });
  }
}
