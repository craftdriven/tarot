import 'package:flutter/material.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/constants/style.dart';
import '../../../resources/constants/text_constants.dart';
import '../../../utils/route/routes_name.dart';

class TarotServiceWidget extends StatelessWidget {
  const TarotServiceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            TarotText.tarotCardsText,
            style: TarotStyle.textTarot.copyWith(
              color: TarotColors.textSecondary,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteName.cardsView);
          },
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
    );
  }
}
