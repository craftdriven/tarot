import 'package:flutter/material.dart';

import '../../resources/constants/text_constants.dart';

class CustomPackageCard extends StatelessWidget {
  const CustomPackageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
        ),
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xff272838),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                TarotText.packagesConst[0].toString(),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontFamily: "Tarot-Alientz",
                ),
              ),
              const Text(
                "Standord Offer",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontFamily: "Tarot-Alientz",
                ),
              ),
              const Text(
                "2.9\$ per week",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Tarot-Alientz",
                  color: Color(0xffBFDC12),
                ),
              ),
            ],
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: const Color(0xffBFDC12),
            ),
            child: const Icon(
              Icons.check,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}
