import 'package:flutter/material.dart';
import 'package:tarrot/models/cards_model.dart';
import 'package:tarrot/resources/constants/colors.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';

class ExpendedWidget extends StatelessWidget {
  const ExpendedWidget({
    super.key,
    required this.card,
  });

  final CardsModel card;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DISPLAY CARD IMAGE
            Expanded(
              flex: 1,
              child: CustomCacheImageWidget(
                imageHeight: 300,
                imagewidth: 140,
                imageUrl: card.url.toString(),
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(width: 10),

            // DISPLAY CARD DESCRIPTION
            Expanded(
              flex: 1,
              child: Text(
                card.description.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: TarotColors.textWhite,
                  fontFamily: 'Tarot-Serif',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
