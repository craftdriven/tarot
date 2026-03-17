import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/models/user_model.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';
import '../../../resources/constants/colors.dart';

class ProfileContainerWidget extends StatelessWidget {
  final UserModel user;
  final double ratingValue;

  const ProfileContainerWidget({
    super.key,
    required this.ratingValue,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 15,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: TarotColors.textWhite,
              ),
              color: TarotColors.containerColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: CircleAvatar(
              radius: 45,
              child: ClipOval(
                  child: user.profile != null
                      ? CustomCacheImageWidget(
                          imageUrl: user.profile.toString(),
                          imageHeight: 200,
                          imagewidth: 200,
                          fit: BoxFit.cover,
                        )
                      : const Icon(
                          Iconsax.user,
                          color: TarotColors.white,
                          size: 70,
                        )),
            ),
          ),
        ),

        // Rating Icon
        Positioned(
          bottom: 5,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.yellow,
                  size: 15,
                ),
                Text(
                  ratingValue.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
