import 'package:flutter/material.dart';

import '../../../../resources/constants/colors.dart';
import '../../../../resources/constants/sizes.dart';
import '../../../../widgets/custom_btn.dart';

class EditProfileDividerAndDiscardButton extends StatelessWidget {
  const EditProfileDividerAndDiscardButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(
          color: TarotColors.darkGrey,
          thickness: 0.5,
          indent: 20,
          endIndent: 20,
        ),

        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 3),

        // Discard Button
        CustomButton(
          ontap: () {},
          btnRadius: 50,
          btnHeight: 45,
          btnColor: TarotColors.textSecondary,
          btnText: "Discard",
        ),
      ],
    );
  }
}
