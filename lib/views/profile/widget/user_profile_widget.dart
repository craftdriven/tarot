import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/models/user_model.dart';
import 'package:tarrot/view_model/edit_profile_view_model.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';
import '../../../resources/constants/colors.dart';
import '../../../resources/constants/style.dart';
import '/resources/constants/sizes.dart';

class UserProfileWidget extends StatelessWidget {
  final UserModel user;
  const UserProfileWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            padding: const EdgeInsets.only(top: 60),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 15,
              ),
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                border: Border.all(
                  color: TarotColors.textWhite,
                ),
                color: TarotColors.containerColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: TarotSizes.spaceBtwItems * 2),
                  const Text(
                    "Phone",
                    style: TarotStyle.textTarot,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Iconsax.mobile,
                        color: TarotColors.textWhite,
                      ),
                      const SizedBox(width: TarotSizes.spaceBtwItems / 2),
                      Text(
                        user.phone.toString(),
                        style: TarotStyle.textTarot,
                      ),
                    ],
                  ),
                  const SizedBox(height: TarotSizes.spaceBtwItems * 2),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Personal Info",
                        style: TarotStyle.textTarot,
                      ),
                      Text(
                        "Settings",
                        style: TarotStyle.textTarot,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 135,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(
                  color: TarotColors.textWhite,
                  strokeAlign: CircularProgressIndicator.strokeAlignCenter,
                ),
                color: TarotColors.containerColor,
                borderRadius: BorderRadius.circular(100),
              ),
              child: CircleAvatar(
                radius: 45,
                child: ClipOval(
                  child: Consumer<EditProfileViewModel>(
                    builder: (context, value, child) {
                      return InkWell(
                        onTap: () {
                          value.getImageFromGallery();
                        },
                        child: value.image != null
                            ? Image.file(
                                value.image!.absolute,
                                fit: BoxFit.cover,
                                height: 200,
                                width: 200,
                              )
                            : user.profile != null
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
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
