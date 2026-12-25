import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookRequestRespondButton extends StatelessWidget {
  const BookRequestRespondButton({
    Key? key,
    required this.isAccept,
  }) : super(key: key);
  final bool isAccept;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 163.w,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).hintColor),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {},
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: isAccept
                  ? const Icon(Icons.check, color: Colors.green)
                  : const Icon(Icons.close, color: Colors.red),
            ),
          ),
        ),
      ),
    );
  }
}
