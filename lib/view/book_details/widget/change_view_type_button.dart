import 'package:flutter/material.dart';
import '../../../util/constants/const_colors.dart';
import 'details_review_view_switch.dart';

class ChangeViewTypeButton extends StatelessWidget {
  const ChangeViewTypeButton({
    Key? key,
    required this.selectedDetailsViewType,
    required this.onTap,
    required this.title,
    required this.buttonType,
  }) : super(key: key);
  final BookDetailsViewType selectedDetailsViewType;
  final BookDetailsViewType buttonType;
  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Text(
            title,
            style: Theme.of(context).textTheme.subtitle1?.copyWith(
                  color: selectedDetailsViewType == buttonType
                      ? kWhiteColor
                      : kLightBlackColor,
                ),
          ),
        ),
      ),
    );
  }
}
