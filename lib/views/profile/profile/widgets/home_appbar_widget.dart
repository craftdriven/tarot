import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/app_logo_widget.dart';
import '../../../../models/user_model.dart';
import '../../../../resources/constants/colors.dart';
import '../../../../resources/constants/style.dart';
import '../../../../resources/constants/text_constants.dart';
import '../../edit_profile/edit_profile_view.dart';

class HomeAppBarWidget extends StatelessWidget {
  const HomeAppBarWidget({
    super.key,
    required this.user,
  });

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //Tarot App Logo
          const AppLogoWidget(logoSize: 45),

          // Profile Text
          const Text(
            TarotText.myProfile,
            style: TarotStyle.textTarot,
          ),

          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditProfileView(user: user),
                ),
              );
            },
            icon: const Icon(
              Iconsax.edit,
              color: TarotColors.white,
            ),
          )
        ],
      ),
    );
  }
}
