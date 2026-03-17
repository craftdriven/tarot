import 'package:flutter/material.dart';

import '../../../../common/widgets/custom_progress_indicator.dart';
import '../../../../resources/constants/colors.dart';

class CustomAdminProgres extends StatelessWidget {
  const CustomAdminProgres({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 210,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TarotColors.primaryBackground),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomTarotProgressIndicator(
            text: "Profit",
            value: 0.7,
            color: Colors.green,
          ),
          SizedBox(width: 10),
          CustomTarotProgressIndicator(
            text: "Profit",
            value: 0.7,
            color: Colors.green,
          ),
          SizedBox(width: 10),
          CustomTarotProgressIndicator(
            text: "Readers",
            value: 0.7,
            color: TarotColors.darkGrey,
          ),
          SizedBox(width: 10),
          CustomTarotProgressIndicator(
            text: "User",
            value: 0.7,
            color: TarotColors.warning,
          ),
          SizedBox(width: 10),
          CustomTarotProgressIndicator(
            text: "User",
            value: 0.7,
            color: TarotColors.warning,
          ),
          SizedBox(width: 10),
          CustomTarotProgressIndicator(
            text: "User",
            value: 0.7,
            color: TarotColors.warning,
          )
        ],
      ),
    );
  }
}
