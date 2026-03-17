import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/models/user_model.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';
import '../../../resources/constants/colors.dart';

class ProfileWithRatingWidget extends StatelessWidget {
  final UserModel user;
  final IconData profileIcon;
  final double ratingValue;

  const ProfileWithRatingWidget({
    super.key,
    required this.profileIcon,
    required this.ratingValue,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CircleAvatar(
          radius: 45,
          child: ClipOval(
            child: user.profile != null
                ? CustomCacheImageWidget(
                    imageUrl: user.profile.toString(),
                    imageHeight: 100,
                    imagewidth: 100,
                    fit: BoxFit.cover,
                  )
                : const Icon(
                    Iconsax.user,
                    color: TarotColors.white,
                    size: 70,
                  ),
          ),
        ),

        // Rating Icon
        Positioned(
          bottom: 0,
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
