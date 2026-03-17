import 'package:flutter/material.dart';

import '../../resources/constants/style.dart';

class CustomTarotProgressIndicator extends StatelessWidget {
  final String text;
  final double value;
  final Color color;
  const CustomTarotProgressIndicator({
    super.key,
    required this.text,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 150,
          width: 20,
          child: RotatedBox(
            quarterTurns: -1,
            child: LinearProgressIndicator(
              value: value,
              borderRadius: const BorderRadiusDirectional.all(
                Radius.circular(12),
              ),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          text,
          style: TarotStyle.textTarot,
        ),
      ],
    );
  }
}
