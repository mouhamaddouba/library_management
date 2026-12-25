import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:library_management/model/books_model.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:library_management/util/purchase_book_sheet.dart';
import 'package:library_management/view/pdf_viewer_screen.dart';
import '../../../util/constants/const_locales.dart';
import 'package:get/get.dart';
import '../../widget/general/general_app_actions_button.dart';

class BookPurchaseButtons extends StatelessWidget {
  const BookPurchaseButtons({
    Key? key,
    required this.book,
  }) : super(key: key);
  final SingleBook book;

  @override
  Widget build(BuildContext context) {
    String priceUnit = Get.locale == kArabicLocale ? 'ل س' : "SP";
    return Obx(() {
      return Column(
        children: [
          if (!book.isOwned!.value)
            Column(
              children: [
                /// download pdf button
                if (book.ebook)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 12.h,
                    ),
                    child: GeneralAppActionsButton(
                      onTap: () =>
                          showPurchaseSheet(book, PurchaseType.pdfCopy),
                      title:
                          "${locale.tr('download_pdf')} (${book.eBookPrice} $priceUnit)",
                      width: MediaQuery.of(context).size.width,
                    ),
                  )

                /// borrow book button
                else if (!book.ebook && book.copies > 0)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 12.h,
                    ),
                    child: GeneralAppActionsButton(
                      onTap: () => showPurchaseSheet(book, PurchaseType.buy),
                      title: '${locale.tr('buy')} (${book.price} $priceUnit)',
                      width: MediaQuery.of(context).size.width,
                    ),
                  ),
              ],
            ),

          /// continue read button
          Padding(
            padding: EdgeInsets.only(
              top: 10.h,
              bottom: 45.h,
            ),
            child: GeneralAppActionsButton(
              onTap: book.isOwned!.value
                  ? () {
                      if (book.pdfLink != '') {
                        Get.to(() => PdfViewerScreen(
                              book: book,
                            ));
                      } else {
                        Fluttertoast.showToast(msg: 'رابط الملف غير متوفر');
                      }
                    }
                  : () => showPurchaseSheet(book, PurchaseType.borrow),
              title: book.isOwned!.value
                  ? locale.tr('continue_reading')
                  : '${locale.tr('borrow_book')} (${book.priceForBorrow} $priceUnit)',
              width: MediaQuery.of(context).size.width,
              isOutLine: true,
            ),
          ),
        ],
      );
    });
  }
}
