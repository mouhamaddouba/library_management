import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/model/books_model.dart';
import 'package:library_management/util/constants/const_prefs_keys.dart';
import 'package:pdfx/pdfx.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../util/motion/motion.dart';
import '../util/theme/app_palette.dart';
import 'widget/general/app_linear_loading_indicator.dart';
import 'widget/general/app_loading_indicator.dart';
import 'widget/general/general_back_button.dart';
import 'widget/general/glass.dart';
import 'widget/general/loading_error_widget.dart';

/// Distraction-free reader. Tap the page to show or hide the bars; the
/// position is remembered per book.
class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({super.key, required this.book});
  final SingleBook book;

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  PdfControllerPinch? pdfController;
  bool failed = false;
  bool chrome = true;
  int page = 1;
  int pages = 0;

  Future<PdfDocument> _open() async {
    final link = widget.book.pdfLink;
    if (link.startsWith('asset://')) {
      return PdfDocument.openAsset(link.replaceFirst('asset://', ''));
    }
    if (link.startsWith('/') || link.startsWith('file://')) {
      return PdfDocument.openFile(link.replaceFirst('file://', ''));
    }
    if (kIsWeb) {
      final file = await DefaultCacheManager().getSingleFile(link);
      return PdfDocument.openData(file.readAsBytes());
    }
    File file = await DefaultCacheManager().getSingleFile(link);
    return PdfDocument.openFile(file.path);
  }

  Future<void> initFile() async {
    try {
      setState(() => failed = false);
      SharedPreferences preferences = await SharedPreferences.getInstance();
      int initialPage = preferences.getInt('${widget.book.id}page') ?? 1;
      final document = _open();
      final opened = await document;
      pages = opened.pagesCount;
      page = initialPage.clamp(1, pages);
      pdfController = PdfControllerPinch(document: document, initialPage: page);
      await preferences.setString(
        kLastOpenedBookKey,
        jsonEncode(widget.book.toJson()),
      );
      if (mounted) setState(() {});
    } catch (exception) {
      if (kDebugMode) debugPrint('$exception');
      if (mounted) setState(() => failed = true);
    }
  }

  Future saveReadValue(int newPageIndex) async {
    setState(() => page = newPageIndex);
    final total = pages == 0 ? 1 : pages;
    double currentReadPercent = (newPageIndex / total).clamp(0.0, 1.0);
    SharedPreferences preferences = await SharedPreferences.getInstance();
    widget.book.readPercentage.value = currentReadPercent;
    preferences.setDouble(widget.book.id, currentReadPercent);
    preferences.setInt('${widget.book.id}page', newPageIndex);
  }

  @override
  void initState() {
    initFile();
    super.initState();
  }

  @override
  void dispose() {
    pdfController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final padding = MediaQuery.paddingOf(context);
    return Scaffold(
      backgroundColor: p.surfaceAlt,
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => setState(() => chrome = !chrome),
              child: failed
                  ? LoadingErrorWidget(onTap: initFile)
                  : pdfController == null
                  ? const AppLoadingIndicator()
                  : PdfViewPinch(
                      controller: pdfController!,
                      padding: 12,
                      backgroundDecoration: BoxDecoration(color: p.surfaceAlt),
                      onPageChanged: saveReadValue,
                    ),
            ),
          ),
          AnimatedPositioned(
            duration: Motion.calm,
            curve: Motion.ease,
            top: chrome ? padding.top + 8 : -120,
            left: 16,
            right: 16,
            child: Glass(
              radius: 26,
              padding: const EdgeInsets.all(6),
              child: Row(
                children: [
                  const GeneralBackButton(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.book.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleSmall,
                        ),
                        Text(
                          widget.book.author.name,
                          maxLines: 1,
                          style: context.text.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  if (pages > 0)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 12),
                      child: Text(
                        locale.tr(
                          'page_of',
                          namedArgs: {'page': '$page', 'total': '$pages'},
                        ),
                        style: context.text.labelMedium,
                      ),
                    ),
                ],
              ),
            ),
          ),
          AnimatedPositioned(
            duration: Motion.calm,
            curve: Motion.ease,
            bottom: chrome ? padding.bottom + 16 : -60,
            left: 32,
            right: 32,
            child: AppLinearLoadingIndicator(
              value: pages == 0 ? 0 : page / pages,
              height: 5,
            ),
          ),
        ],
      ),
    );
  }
}
