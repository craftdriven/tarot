import 'package:flutter/material.dart';

import '/common/widgets/app_logo_widget.dart';
import '/resources/constants/colors.dart';
import '/resources/constants/text_constants.dart';

class TarotSearchProfileWidget extends StatelessWidget {
  final String abbBarText;
  const TarotSearchProfileWidget({
    super.key,
    this.abbBarText = TarotText.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          //Tarot App Logo
          const AppLogoWidget(logoSize: 45),

          SizedBox(width: MediaQuery.of(context).size.width / 3.5),

          // Tarot Welcome Text
          Text(
            abbBarText,
            style: const TextStyle(
              color: TarotColors.textWhite,
              fontFamily: 'Tarot-Serif',
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}
