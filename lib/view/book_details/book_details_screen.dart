import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/view/book_details/widget/book_details_header.dart';
import 'package:library_management/view/book_details/widget/book_purchase_buttons.dart';
import 'package:library_management/view/book_details/widget/details_review_view_switch.dart';
import '../../control/global/user_controller.dart';
import '../../model/books_model.dart';
import '../../util/constants/const_controller_tags.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({
    super.key,
    required this.book,
    this.libraryID = '',
    this.heroTag,
  });

  final SingleBook book;
  final String libraryID;

  /// tag of the cover the page was opened from, for the shared flight
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final UserController user = Get.find(tag: kUserControllerTag);
    final canBuy = !(user.userData?.user.isLibrarian ?? false);
    return Scaffold(
      extendBody: true,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: BookDetailsHeader(
              book: book,
              libraryID: libraryID,
              heroTag: heroTag ?? libraryID + book.id,
            ),
          ),
          SliverToBoxAdapter(
            child: DetailsReviewAndReviewWidget(bookDetails: book),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height:
                  MediaQuery.paddingOf(context).bottom + (canBuy ? 120 : 32),
            ),
          ),
        ],
      ),
      bottomNavigationBar: canBuy ? BookPurchaseButtons(book: book) : null,
    );
  }
}
