import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../models/user_model.dart';
import '../../../resources/constants/colors.dart';
import '../../../resources/constants/sizes.dart';
import '../../../resources/constants/style.dart';
import '../../../view_model/edit_profile_view_model.dart';
import '../../../widgets/custom_btn.dart';
import '/resources/constants/text_constants.dart';
import '/views/profile/widget/user_profile_widget.dart';
import 'wdgets/edit_profile_divider_and_discard_btn.dart';
import 'wdgets/edit_profile_form.dart';

class EditProfileView extends StatefulWidget {
  final UserModel user;
  const EditProfileView({super.key, required this.user});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersive,
      overlays: SystemUiOverlay.values,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
            child: ListView(children: [
          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          // My Profile Text
          const Align(
            child: Text(
              TarotText.myProfile,
              style: TarotStyle.textTarot,
            ),
          ),

          // Sizedbox
          const SizedBox(height: TarotSizes.spaceBtwItems / 2),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Profile Widget
              UserProfileWidget(user: widget.user),

              // Sizedbox
              const SizedBox(height: TarotSizes.spaceBtwItems / 2),

              // EDIT PROFILE FORM
              EditProfileForm(user: widget.user),

              // Sizedbox
              const SizedBox(height: TarotSizes.spaceBtwItems * 2),

              // Save Button
              Consumer<EditProfileViewModel>(
                builder: (context, value, child) {
                  return CustomButton(
                    ontap: () async {
                      UserModel saveUser = widget.user;
                      if (value.image == null) {
                        value.updateUserProfile(saveUser);
                      } else {
                        debugPrint(
                            "Image and Users: ${value.image!} $saveUser");
                        value.uploadImageToFirebase(value.image!, saveUser);
                      }
                    },
                    btnRadius: 50,
                    btnHeight: 45,
                    loading: value.isLoading,
                    btnText: "Save",
                  );
                },
              ),

              // Sizedbox
              const SizedBox(height: TarotSizes.spaceBtwItems / 3),

              // EDIT PROFILE DIVIDER AND DISCARD BUTTON
              const EditProfileDividerAndDiscardButton(),

              // Sizedbox
              const SizedBox(height: TarotSizes.spaceBtwItems * 2),
            ],
          ),
        ])),
      ),
    );
  }
}
