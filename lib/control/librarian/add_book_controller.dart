import 'package:file_picker/file_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/librarian/library_books_controller.dart';
import 'package:library_management/util/show_dialog.dart';
import 'dart:io';
import 'package:dio/dio.dart' as network;
import '../../model/authors_model.dart';
import '../../util/api/api_links.dart';
import '../../util/api/app_dio.dart';
import '../../util/api/server_errors_handler.dart';
import '../../util/constants/const_controller_tags.dart';
import '../../util/show_toast.dart';
import '../../view/library/add_book/widget/date_picker_dialog.dart';
import '../global/user_controller.dart';
import 'package:easy_localization/easy_localization.dart' as locale;

class AddBookController extends GetxController {
  bool loadingData = false;

  late final TextEditingController nameController;
  late final TextEditingController nameArabicController;

  late final TextEditingController descriptionController;
  late final TextEditingController descriptionArabicController;

  late final TextEditingController ePriceController;
  late final TextEditingController buyPriceController;
  late final TextEditingController borrowPriceController;

  late final TextEditingController copiesCountController;

  File? bookCoverFile;
  File? bookPdfFile;
  DateTime? publishDate;
  SingleAuthor? bookAuthor;

  void pickFile({bool pickPdf = false}) async {
    final PlatformFile? result = pickPdf
        ? await FilePicker.pickFile(
            type: FileType.custom,
            allowedExtensions: ['pdf'],
          )
        : await FilePicker.pickFile(type: FileType.image);

    if (result?.path != null) {
      File file = File(result!.path!);
      if (pickPdf) {
        bookPdfFile = file;
      } else {
        bookCoverFile = file;
      }
    }
    update();
  }

  void pickPublishDate() async {
    publishDate = await showBookPublishDatePicker() ?? publishDate;
    update();
  }

  void selectAuthor(SingleAuthor? author) {
    bookAuthor = author;
    update();
  }

  /// Uploads to Firebase Storage, or keeps the local path when the app runs
  /// on the bundled demo server (or Firebase is not set up on this device).
  Future<String> uploadFile(File file) async {
    if (ApiLinks.useMockApi || Firebase.apps.isEmpty) {
      return file.path;
    }
    TaskSnapshot taskSnapshot = await FirebaseStorage.instance
        .ref(file.path.split('/').last)
        .putFile(file);
    return taskSnapshot.ref.getDownloadURL();
  }

  double? _number(TextEditingController controller) =>
      double.tryParse(controller.text.trim().replaceAll(',', ''));

  String? validate() {
    if (nameController.text.trim().isEmpty) {
      return locale.tr('missing_book_name');
    }
    if (bookAuthor == null) return locale.tr('missing_author');
    if (publishDate == null) return locale.tr('missing_release_date');
    if (_number(buyPriceController) == null ||
        _number(borrowPriceController) == null ||
        _number(ePriceController) == null ||
        int.tryParse(copiesCountController.text.trim()) == null) {
      return locale.tr('missing_prices');
    }
    return null;
  }

  Future<void> uploadBook() async {
    final problem = validate();
    if (problem != null) {
      showAppToast(problem, tone: ToastTone.error);
      return;
    }

    loadingData = true;
    update();

    try {
      String coverLink = bookCoverFile == null
          ? ''
          : await uploadFile(bookCoverFile!);
      String pdfLink = bookPdfFile == null
          ? ''
          : await uploadFile(bookPdfFile!);
      if (kDebugMode) {
        debugPrint('cover link $coverLink');
      }

      final dio = createDio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      await dio.post(
        ApiLinks.domainLink + ApiLinks.booksLink,
        options: network.Options(
          headers: {
            "Authorization": "Bearer ${userController.userData!.accessToken}",
          },
        ),
        data: {
          "title": nameController.text.trim(),
          "titleAr": nameArabicController.text.trim(),
          "description": descriptionController.text.trim(),
          "descriptionAr": descriptionArabicController.text.trim(),
          "copies": int.parse(copiesCountController.text.trim()),
          "pulbishedDate": publishDate!.toIso8601String(),
          "eBookPrice": _number(ePriceController),
          "price": _number(buyPriceController),
          "priceForBorrow": _number(borrowPriceController),
          "ebook": bookPdfFile != null,
          "pdfLink": pdfLink,
          "cover": coverLink,
          "author": bookAuthor!.id,
        },
      );
      loadingData = false;
      update();
      if (Get.isRegistered<LibraryBooksController>(
        tag: kLibrarianBooksControllerTag,
      )) {
        final LibraryBooksController libraryBooksController = Get.find(
          tag: kLibrarianBooksControllerTag,
        );
        libraryBooksController.getLibrarianBooks();
      }
      await showAppDialog(
        locale.tr('upload_book_success'),
        icon: Icons.check_rounded,
        acceptFunction: () {
          Get.back();
          Get.back();
        },
      );
    } catch (exception) {
      loadingData = false;
      update();
      showAppDialog(
        locale.tr('default_error_message'),
        icon: Icons.cloud_off_rounded,
      );
      serverErrorsHandler(exception);
    }
  }

  @override
  void onInit() {
    nameController = TextEditingController();
    descriptionController = TextEditingController();
    ePriceController = TextEditingController();
    buyPriceController = TextEditingController();
    borrowPriceController = TextEditingController();
    nameArabicController = TextEditingController();
    descriptionArabicController = TextEditingController();
    copiesCountController = TextEditingController(text: '1');
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    descriptionController.dispose();
    ePriceController.dispose();
    buyPriceController.dispose();
    borrowPriceController.dispose();
    nameArabicController.dispose();
    descriptionArabicController.dispose();
    copiesCountController.dispose();
    super.onClose();
  }
}
