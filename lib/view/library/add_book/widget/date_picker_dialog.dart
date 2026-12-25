import 'package:library_management/util/ui/material.dart';
import 'package:get/get.dart';

/// Asks for the release date of a new book. The picker follows the app
/// theme (paper surface, library green header).
Future<DateTime?> showBookPublishDatePicker({DateTime? initialDate}) async {
  final now = DateTime.now();
  final DateTime? selectedDate = await showDatePicker(
    context: Get.context!,
    initialDate: initialDate ?? now,
    firstDate: DateTime(1900),
    lastDate: now,
    initialEntryMode: DatePickerEntryMode.calendarOnly,
  );

  return selectedDate;
}
