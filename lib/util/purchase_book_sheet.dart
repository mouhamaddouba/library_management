import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/util/constants/const_locales.dart';
import 'package:library_management/view/widget/general/general_app_actions_button.dart';
import '../model/books_model.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'api/make_purchase.dart';

enum PurchaseType { buy, borrow, pdfCopy }

void showPurchaseSheet(SingleBook book, PurchaseType purchaseType) {
  double purchasePrice = book.price;
  String priceUnit = Get.locale == kArabicLocale ? 'ل.س' : "SP";
  if (purchaseType == PurchaseType.borrow) {
    purchasePrice = book.priceForBorrow;
  } else if (purchaseType == PurchaseType.pdfCopy) {
    purchasePrice = book.eBookPrice;
  }
  bool sheetIsDismissible = true;
  bool purchaseSuccess = false;

  showModalBottomSheet(
      context: Get.context!,
      isDismissible: sheetIsDismissible,
      builder: (context) {
        return Container(
          color: Theme.of(context).cardColor,
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: StatefulBuilder(builder: (context, setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      purchaseSuccess
                          ? locale.tr('enjoy_book')
                          : '${locale.tr('confirm_payment1')} ${purchaseType.name} ${locale.tr('confirm_payment2')}',
                      style: Theme.of(context).textTheme.headline5,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    if (!purchaseSuccess)
                      Text(
                        '${locale.tr('book_cost')} "$purchasePrice $priceUnit"',
                        style: Theme.of(context).textTheme.headline4,
                        textAlign: TextAlign.center,
                      ),
                    const SizedBox(
                      height: 40,
                    ),
                    if (!sheetIsDismissible)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else
                      GeneralAppActionsButton(
                        title: purchaseSuccess
                            ? locale.tr('ok')
                            : locale.tr('pay_and_continue'),
                        onTap: !purchaseSuccess
                            ? () async {
                                setState(() {
                                  sheetIsDismissible = false;
                                });
                                purchaseSuccess = await makePurchase(
                                  purchaseType: purchaseType,
                                  purchasePrice: purchasePrice,
                                  bookId: book.id,
                                );
                                setState(() {
                                  book.isOwned?.value = true;
                                  sheetIsDismissible = true;
                                });
                              }
                            : Get.back,
                      )
                  ],
                );
              })),
        );
      });
}
