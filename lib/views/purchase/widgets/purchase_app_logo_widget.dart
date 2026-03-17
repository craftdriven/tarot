import 'package:flutter/material.dart';

import '../../../resources/constants/image.dart';
import '../../../resources/constants/style.dart';

class PurchaseAppLogoWidget extends StatelessWidget {
  const PurchaseAppLogoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // APP LOGO
        SizedBox(
          width: 100,
          child: Center(
            child: Image.asset(
              splashLogo,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ),

        // SIZEDBOX
        const SizedBox(height: 15),

        // PURCHASES TEXT TITLE
        const Align(
          alignment: Alignment.center,
          child: Text(
            "Enhance your experience when using\n our one of the packages",
            textAlign: TextAlign.center,
            style: TarotStyle.textTarot,
          ),
        ),
      ],
    );
  }
}
