import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../resources/constants/image.dart';

class CustomSocialButtomForHome extends StatelessWidget {
  const CustomSocialButtomForHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // SOCIAL BUTTON
        CupertinoButton(
          onPressed: () {},
          padding: const EdgeInsets.all(4),
          child: CircleAvatar(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    socialImages[0],
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        // SIZEDBOX
        const SizedBox(width: 4),

        // SOCIAL BUTTON
        CupertinoButton(
          onPressed: () {},
          padding: const EdgeInsets.all(4),
          child: CircleAvatar(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    socialImages[1],
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        // SIZEDBOX
        const SizedBox(width: 4),

        // SOCIAL BUTTON
        CupertinoButton(
          onPressed: () {},
          padding: const EdgeInsets.all(4),
          child: CircleAvatar(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    socialImages[2],
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),

        // SIZEBOX
        const SizedBox(width: 4),

        // SOCIAL BUTTON
        CupertinoButton(
          onPressed: () {},
          padding: const EdgeInsets.all(4),
          child: CircleAvatar(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    socialImages[3],
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
