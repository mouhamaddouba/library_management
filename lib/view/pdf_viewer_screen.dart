import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:library_management/util/constants/const_prefs_keys.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/general_back_button.dart';
import 'package:pdfx/pdfx.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/books_model.dart';

class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({Key? key, required this.book}) : super(key: key);
  final SingleBook book;
  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  PdfControllerPinch? pdfController;

  initFile() async {
    File file = await DefaultCacheManager().getSingleFile(widget.book.pdfLink);

    setState(() {});
    SharedPreferences preferences = await SharedPreferences.getInstance();
    int initialPage = preferences.getInt('${widget.book.id}page') ?? 0;

    pdfController = PdfControllerPinch(
      document: PdfDocument.openFile(file.path),
      initialPage: initialPage,
    );
    await preferences.setString(
        kLastOpenedBookKey, jsonEncode(widget.book.toJson()));
  }

  Future saveReadValue(int newPageIndex) async {
    double currentReadPercent =
        newPageIndex / ((pdfController?.pagesCount) ?? pdfController!.page);
    SharedPreferences preferences = await SharedPreferences.getInstance();
    widget.book.readPercentage.value = currentReadPercent;
    preferences.setDouble(widget.book.id, currentReadPercent);
    if (newPageIndex != 1) {
      preferences.setInt('${widget.book.id}page', newPageIndex);
    }
  }

  @override
  void initState() {
    initFile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      alignment: Alignment.center,
      children: [
        pdfController != null
            ? PdfViewPinch(
                controller: pdfController!,
                onPageChanged: (newPageIndex) {
                  saveReadValue(newPageIndex);
                },
              )
            : const AppLoadingIndicator(),
        Column(
          children: [
            Row(
              children: const [
                GeneralBackButton(),
              ],
            )
          ],
        )
      ],
    ));
  }
}
