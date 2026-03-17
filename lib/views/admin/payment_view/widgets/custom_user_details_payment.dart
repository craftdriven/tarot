import 'package:flutter/material.dart';

import '../../../../resources/constants/colors.dart';

class CustomUserDetailsPayment extends StatelessWidget {
  final String title;
  final String titleValue;
  const CustomUserDetailsPayment(
      {super.key, required this.title, required this.titleValue});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titleValue,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: TarotColors.white,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: TextStyle(
            color: TarotColors.grey40,
          ),
        ),
      ],
    );
  }
}
