import 'package:flutter/material.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/constants/text_constants.dart';

class RecommendTarotCardReader extends StatelessWidget {
  const RecommendTarotCardReader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            TarotText.rTarotCardReaders,
            style: TextStyle(
              color: TarotColors.textWhite,
              fontFamily: 'Tarot-Serif',
              fontSize: 14,
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              "See all",
              style: TextStyle(
                color: TarotColors.textWhite,
                fontFamily: 'Tarot-Serif',
                fontSize: 14,
                decoration: TextDecoration.underline,
                decorationColor: TarotColors.textWhite,
              ),
            ),
          )
        ],
      ),
    );
  }
}
