import 'package:flutter/cupertino.dart';
import 'package:iconsax/iconsax.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/constants/style.dart';

class TarotFeatureWidget extends StatelessWidget {
  const TarotFeatureWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: TarotColors.textWhite),
        borderRadius: BorderRadius.circular(12),
        color: TarotColors.containerColor,
      ),
      width: MediaQuery.of(context).size.width,
      child: ListView.builder(
        itemCount: 4,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          List<IconData> icons = [
            Iconsax.call,
            Iconsax.video,
            Iconsax.message,
            Iconsax.info_circle4,
          ];
          List<String> iconsText = [
            "Call",
            "Video",
            "Message",
            "Info",
          ];
          return CupertinoButton(
            onPressed: () {},
            padding: const EdgeInsets.all(0),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: TarotColors.textWhite),
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xff483643),
                    ),
                    height: 75,
                    width: 75,
                    margin: const EdgeInsets.all(4),
                    child: Center(
                      child: Icon(
                        icons[index],
                        color: TarotColors.textWhite,
                        size: 30,
                      ),
                    ),
                  ),
                  Text(
                    iconsText[index],
                    style: TarotStyle.textTarot,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
