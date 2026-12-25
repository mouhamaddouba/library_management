import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_management/control/librarian/library_books_controller.dart';
import 'package:library_management/util/show_dialog.dart';
import 'dart:io';
import 'package:dio/dio.dart' as network;
import '../../model/authors_model.dart';
import '../../util/api/api_links.dart';
import '../../util/api/server_errors_handler.dart';
import '../../util/constants/const_controller_tags.dart';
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

  var storage = FirebaseStorage.instance;

  File? bookCoverFile;
  File? bookPdfFile;
  DateTime? publishDate;
  SingleAuthor? bookAuthor;

  void pickFile({bool pickPdf = false}) async {
    late FilePickerResult? result;
    if (pickPdf) {
      result = await FilePicker.platform.pickFiles(
          type: FileType.custom, allowedExtensions: ['jpg', 'pdf', 'doc']);
    } else {
      result = await FilePicker.platform.pickFiles(
        type: FileType.image,
      );
    }

    if (result != null) {
      File file = File(result.files.single.path!);
      if (pickPdf) {
        bookPdfFile = file;
      } else {
        bookCoverFile = file;
      }
    } else {
      // User canceled the picker
    }
    update();
  }

  void pickPublishDate() async {
    publishDate = await showBookPublishDatePicker();
    update();
  }

  Future<String> uploadFileToFirebase(File file) async {
    TaskSnapshot taskSnapshot =
        await storage.ref(file.path.split('/').last).putFile(file);
    final String downloadUrl = await taskSnapshot.ref.getDownloadURL();

    return downloadUrl;
  }

  uploadBook() async {
    if (bookCoverFile == null) {
      showAppDialog('missing data');
      return;
    }

    loadingData = true;
    update();
    String coverLink = await uploadFileToFirebase(bookCoverFile!);
    String pdfLink = '';

    if (bookPdfFile != null) {
      pdfLink = await uploadFileToFirebase(bookPdfFile!);
    }
    if (kDebugMode) {
      print('image link $coverLink');
    }

    /// upload data
    try {
      update();
      network.Dio dio = network.Dio();
      final UserController userController = Get.find(tag: kUserControllerTag);
      await dio.post(
        ApiLinks.domainLink + ApiLinks.booksLink,
        options: network.Options(headers: {
          "Authorization": "Bearer ${userController.userData!.accessToken}"
        }),
        data: {
          "title": nameController.text,
          "titleAr": nameArabicController.text,
          "description": descriptionController.text,
          "descriptionAr": descriptionArabicController.text,
          "copies": double.parse(copiesCountController.text),
          "pulbishedDate": publishDate.toString(),
          "eBookPrice": double.parse(ePriceController.text),
          "price": double.parse(buyPriceController.text),
          "priceForBorrow": double.parse(borrowPriceController.text),
          "ebook": bookPdfFile == null,
          "pdfLink": pdfLink,
          "cover": coverLink,
          "author": bookAuthor!.id,
        },
      );
      showAppDialog(locale.tr('upload_book_success'));
      if (Get.isRegistered(tag: kLibrarianBooksControllerTag)) {
        final LibraryBooksController libraryBooksController =
            Get.find(tag: kLibrarianBooksControllerTag);
        libraryBooksController.getLibrarianBooks();
      }
    } catch (exception) {
      loadingData = false;
      update();
      showAppDialog(locale.tr('default_error_message'));
      serverErrorsHandler(exception);
    }

    loadingData = false;
    update();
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
    copiesCountController = TextEditingController();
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
