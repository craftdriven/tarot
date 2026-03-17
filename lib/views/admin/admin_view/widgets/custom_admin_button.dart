import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../resources/constants/colors.dart';
import '../../../../resources/constants/style.dart';

class CustomAdminButton extends StatelessWidget {
  const CustomAdminButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Add your onTap functionality here
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 2 - 16,
        margin: const EdgeInsets.all(8),
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: TarotColors.primaryBackground),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.user,
              size: 45,
              color: TarotColors.white,
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                "Button",
                style: TarotStyle.textTarot,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
