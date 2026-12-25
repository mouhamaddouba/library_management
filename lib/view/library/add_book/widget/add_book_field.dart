import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import 'package:get/get.dart';

enum AddBookFieldType {
  name,
  nameAr,
  description,
  descriptionAr,
  ePrice,
  buyPrice,
  borrowPrice,
  copiesCount
}

class AddBookField extends StatefulWidget {
  const AddBookField({
    required this.type,
    Key? key,
    this.height = 64,
  }) : super(key: key);
  final AddBookFieldType type;
  final double? height;

  @override
  State<AddBookField> createState() => _AddBookFieldState();
}

class _AddBookFieldState extends State<AddBookField> {
  late TextEditingController fieldController;
  final AddBookController addBookController = Get.put(
    AddBookController(),
    tag: kAddBookControllerTag,
  );

  @override
  void initState() {
    if (widget.type == AddBookFieldType.name) {
      fieldController = addBookController.nameController;
    }

    if (widget.type == AddBookFieldType.description) {
      fieldController = addBookController.descriptionController;
    }

    if (widget.type == AddBookFieldType.nameAr) {
      fieldController = addBookController.nameArabicController;
    }

    if (widget.type == AddBookFieldType.descriptionAr) {
      fieldController = addBookController.descriptionArabicController;
    }

    if (widget.type == AddBookFieldType.ePrice) {
      fieldController = addBookController.ePriceController;
    }

    if (widget.type == AddBookFieldType.buyPrice) {
      fieldController = addBookController.buyPriceController;
    }

    if (widget.type == AddBookFieldType.borrowPrice) {
      fieldController = addBookController.borrowPriceController;
    }

    if (widget.type == AddBookFieldType.copiesCount) {
      fieldController = addBookController.copiesCountController;
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height?.h,
      width: MediaQuery.of(context).size.width,
      child: TextFormField(
        controller: fieldController,
        maxLines: (widget.type == AddBookFieldType.description ||
                widget.type == AddBookFieldType.descriptionAr)
            ? 10
            : 1,
        keyboardType: (widget.type == AddBookFieldType.name ||
                widget.type == AddBookFieldType.nameAr ||
                widget.type == AddBookFieldType.description ||
                widget.type == AddBookFieldType.descriptionAr)
            ? TextInputType.text
            : const TextInputType.numberWithOptions(),
        decoration: InputDecoration(
          hintText: locale.tr(widget.type == AddBookFieldType.name
              ? 'book_name'
              : widget.type == AddBookFieldType.nameAr
                  ? 'book_name_arabic'
                  : widget.type == AddBookFieldType.descriptionAr
                      ? 'description_arabic'
                      : widget.type == AddBookFieldType.description
                          ? 'description'
                          : widget.type == AddBookFieldType.ePrice
                              ? 'book_e_price'
                              : widget.type == AddBookFieldType.buyPrice
                                  ? 'book_buy_price'
                                  : widget.type == AddBookFieldType.borrowPrice
                                      ? 'book_borrow_price'
                                      : 'copies count'),
        ),
      ),
    );
  }
}
