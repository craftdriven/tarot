import 'package:flutter/material.dart';

import '../../../../resources/constants/colors.dart';

class CustomDialogInfo extends StatelessWidget {
  final String infoTitle;
  final String infoData;
  const CustomDialogInfo(
      {super.key, required this.infoTitle, required this.infoData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            infoTitle,
            style: const TextStyle(
              color: TarotColors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            infoData,
            style: TextStyle(
              color: TarotColors.grey30,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
