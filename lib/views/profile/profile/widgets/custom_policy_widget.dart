import 'package:flutter/material.dart';

import '../../../../resources/constants/sizes.dart';
import '../../../../resources/constants/text_constants.dart';
import 'custom_expansion_tile.dart';

class CustomPolicyWidget extends StatelessWidget {
  const CustomPolicyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // FAQ's & Policies
        CustomExpansionTile(
          title: TarotText.policieConstrants[0].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),

        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),

        // FAQ's & Policies
        CustomExpansionTile(
          title: TarotText.policieConstrants[1].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),

        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),
        CustomExpansionTile(
          title: TarotText.policieConstrants[2].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),

        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),
        CustomExpansionTile(
          title: TarotText.policieConstrants[3].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),

        // SIZEDBOX
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),

        CustomExpansionTile(
          title: TarotText.policieConstrants[4].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),

        // SIZEDBOX
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),
        CustomExpansionTile(
          title: TarotText.policieConstrants[5].toString(),
          content: TarotText.feedbackSupportData.toString(),
        ),
      ],
    );
  }
}
