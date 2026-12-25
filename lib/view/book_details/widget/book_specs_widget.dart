import 'package:flutter/material.dart';

import '../../../util/constants/const_colors.dart';

class BookSpecsWidget extends StatelessWidget {
  const BookSpecsWidget({Key? key, required this.title, required this.body})
      : super(key: key);
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// copies of book
        Text(
          title,
          style: Theme.of(context).textTheme.bodyText2?.copyWith(
                color: Theme.of(context).cardColor,
              ),
        ),
        const SizedBox(
          height: 3,
        ),

        Text(
          body,
          style: Theme.of(context).textTheme.subtitle1?.copyWith(
                color: kWhiteColor,
              ),
        ),
      ],
    );
  }
}
