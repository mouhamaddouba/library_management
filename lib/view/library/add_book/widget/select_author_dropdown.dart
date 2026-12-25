import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:library_management/control/authors_controller.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/model/authors_model.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:library_management/view/widget/general/app_loading_indicator.dart';
import 'package:library_management/view/widget/general/loading_error_widget.dart';

class SelectAuthorDropDown extends StatelessWidget {
  const SelectAuthorDropDown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.h,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Theme.of(context).hintColor),
      ),
      child: GetBuilder<AddBookController>(
        init: AddBookController(),
        tag: kAddBookControllerTag,
        builder: (addBookController) {
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: addBookController.pickPublishDate,
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: GetBuilder<AuthorsController>(
                  init: AuthorsController(),
                  tag: kAuthorBooksControllerTag,
                  builder: (authorsController) {
                    if (authorsController.loadingData) {
                      return const AppLoadingIndicator();
                    }
                    if (authorsController.hasError) {
                      return LoadingErrorWidget(
                          onTap: authorsController.getAuthors);
                    }

                    addBookController.bookAuthor = authorsController.authors[0];

                    return DropdownButton<SingleAuthor>(
                      isExpanded: true,
                      value: addBookController.bookAuthor,
                      dropdownColor: Theme.of(context).cardColor,
                      onChanged: (selectedAuthor) {
                        addBookController.bookAuthor = selectedAuthor!;
                      },
                      items: [
                        for (SingleAuthor author in authorsController.authors)
                          DropdownMenuItem(
                            value: author,
                            child: Text(
                              author.name,
                              style: Theme.of(context).textTheme.headline5,
                            ),
                          )
                      ],
                    );
                  },
                )),
          );
        },
      ),
    );
  }
}
