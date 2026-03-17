import 'package:flutter/material.dart';
import 'package:tarrot/models/cards_model.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';
import '../../../resources/constants/colors.dart';
import '../../../resources/constants/style.dart';

class TarotCardProfileWidget extends StatelessWidget {
  final CardsModel cards;
  const TarotCardProfileWidget({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: TarotColors.containerColor,
      child: SizedBox(
        width: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // IMAGE TAROT CARD
            CustomCacheImageWidget(
              imageHeight: 140,
              imagewidth: 120,
              imageUrl: cards.url.toString(),
              fit: BoxFit.cover,
            ),

            // SIZEDBOX
            const SizedBox(height: 10),

            // CARD TITLE
            Text(
              cards.title.toString(),
              textAlign: TextAlign.center,
              style: TarotStyle.textTarot.copyWith(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
