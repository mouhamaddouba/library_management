import 'package:library_management/util/ui/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart' as locale;
import 'package:get/get.dart';
import 'package:library_management/control/librarian/add_book_controller.dart';
import 'package:library_management/util/constants/const_controller_tags.dart';
import '../../../../util/motion/pressable.dart';
import '../../../../util/theme/app_palette.dart';
import '../../home_screen/widget/statistics/statistics_item.dart';

enum AddBookFieldType {
  name,
  nameAr,
  description,
  descriptionAr,
  ePrice,
  buyPrice,
  borrowPrice,
  copiesCount,
}

/// One input of the add book form, bound to the matching text controller
/// of [AddBookController].
class AddBookField extends StatefulWidget {
  const AddBookField({required this.type, super.key, this.height});

  final AddBookFieldType type;

  /// minimum height (used by the descriptions)
  final double? height;

  @override
  State<AddBookField> createState() => _AddBookFieldState();
}

class _AddBookFieldState extends State<AddBookField> {
  late final AddBookController addBookController = Get.find(
    tag: kAddBookControllerTag,
  );
  late final TextEditingController fieldController = switch (widget.type) {
    AddBookFieldType.name => addBookController.nameController,
    AddBookFieldType.nameAr => addBookController.nameArabicController,
    AddBookFieldType.description => addBookController.descriptionController,
    AddBookFieldType.descriptionAr =>
      addBookController.descriptionArabicController,
    AddBookFieldType.ePrice => addBookController.ePriceController,
    AddBookFieldType.buyPrice => addBookController.buyPriceController,
    AddBookFieldType.borrowPrice => addBookController.borrowPriceController,
    AddBookFieldType.copiesCount => addBookController.copiesCountController,
  };

  bool get _isDescription =>
      widget.type == AddBookFieldType.description ||
      widget.type == AddBookFieldType.descriptionAr;

  bool get _isText =>
      _isDescription ||
      widget.type == AddBookFieldType.name ||
      widget.type == AddBookFieldType.nameAr;

  bool get _isPrice =>
      widget.type == AddBookFieldType.ePrice ||
      widget.type == AddBookFieldType.buyPrice ||
      widget.type == AddBookFieldType.borrowPrice;

  bool get _isArabic =>
      widget.type == AddBookFieldType.nameAr ||
      widget.type == AddBookFieldType.descriptionAr;

  String get _label => locale.tr(switch (widget.type) {
    AddBookFieldType.name => 'book_name',
    AddBookFieldType.nameAr => 'book_name_arabic',
    AddBookFieldType.description => 'description',
    AddBookFieldType.descriptionAr => 'description_arabic',
    AddBookFieldType.ePrice => 'book_e_price',
    AddBookFieldType.buyPrice => 'book_buy_price',
    AddBookFieldType.borrowPrice => 'book_borrow_price',
    AddBookFieldType.copiesCount => 'copies_field',
  });

  IconData get _icon => switch (widget.type) {
    AddBookFieldType.name => Icons.title_rounded,
    AddBookFieldType.nameAr => Icons.translate_rounded,
    AddBookFieldType.description => Icons.notes_rounded,
    AddBookFieldType.descriptionAr => Icons.notes_rounded,
    AddBookFieldType.ePrice => Icons.tablet_mac_rounded,
    AddBookFieldType.buyPrice => Icons.shopping_bag_outlined,
    AddBookFieldType.borrowPrice => Icons.schedule_rounded,
    AddBookFieldType.copiesCount => Icons.layers_outlined,
  };

  void _stepCopies(int delta) {
    final current = int.tryParse(fieldController.text.trim()) ?? 0;
    final next = (current + delta).clamp(1, 9999);
    fieldController.text = '$next';
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final copies = widget.type == AddBookFieldType.copiesCount;

    final field = TextField(
      controller: fieldController,
      minLines: _isDescription ? 4 : 1,
      maxLines: _isDescription ? 8 : 1,
      textAlign: copies ? TextAlign.center : TextAlign.start,
      textDirection: _isArabic ? TextDirection.rtl : null,
      textInputAction: _isDescription
          ? TextInputAction.newline
          : TextInputAction.next,
      keyboardType: _isText
          ? (_isDescription ? TextInputType.multiline : TextInputType.text)
          : TextInputType.numberWithOptions(decimal: _isPrice),
      inputFormatters: _isText
          ? null
          : [
              FilteringTextInputFormatter.allow(
                copies ? RegExp(r'[0-9]') : RegExp(r'[0-9.,]'),
              ),
            ],
      style: context.text.bodyLarge?.copyWith(height: 1.4),
      decoration: InputDecoration(
        labelText: _label,
        alignLabelWithHint: _isDescription,
        fillColor: p.paper,
        prefixIcon: copies
            ? _StepButton(
                icon: Icons.remove_rounded,
                onTap: () => _stepCopies(-1),
              )
            : Padding(
                padding: EdgeInsetsDirectional.only(
                  start: 14,
                  end: 10,
                  bottom: _isDescription ? 64 : 0,
                ),
                child: Icon(_icon, size: 20),
              ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIcon: copies
            ? _StepButton(icon: Icons.add_rounded, onTap: () => _stepCopies(1))
            : null,
        suffixText: _isPrice ? librarianCurrencyUnit() : null,
        suffixStyle: context.text.labelMedium,
      ),
    );

    if (widget.height == null) return field;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: widget.height!),
      child: field,
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: onTap,
      haptic: false,
      scale: 0.88,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: p.surfaceAlt,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: p.ink),
        ),
      ),
    );
  }
}
