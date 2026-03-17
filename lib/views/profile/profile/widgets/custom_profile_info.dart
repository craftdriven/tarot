import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/utils/route/routes_name.dart';

import '../../../../models/user_model.dart';
import '../../../../resources/constants/colors.dart';
import '../../../../resources/constants/sizes.dart';
import '../../../../resources/constants/style.dart';
import 'custom_policy_widget.dart';
import 'home_appbar_widget.dart';

class CustomProfileInfo extends StatelessWidget {
  final UserModel user;
  const CustomProfileInfo({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // My Profile Text
        HomeAppBarWidget(user: user),

        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),

        // User Profile Widget
        Padding(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          user.userType != null && user.userType == "admin" ||
                                  user.userType == "reader"
                              ? InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      RouteName.inAppPurchaseView,
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: TarotColors.warning
                                            .withOpacity(0.15),
                                      ),
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text(
                                      "Subscription",
                                      style: TextStyle(
                                        color: TarotColors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                              : const Text(
                                  "Settings",
                                  style: TarotStyle.textTarot,
                                ),
                          if (user.userType != null && user.userType == "admin")
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                    context, RouteName.adminView);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: TarotColors.grey.withOpacity(0.15),
                                  ),
                                  color: TarotColors.grey60.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  "Admin Panel",
                                  style: TextStyle(
                                    color: TarotColors.grey30,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                          else
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RouteName.feedbackAndSurveyView,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color:
                                        TarotColors.warning.withOpacity(0.15),
                                  ),
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  "Feedback & Support",
                                  style: TextStyle(
                                    color: TarotColors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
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
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: user.profile != null
                          ? Image.network(
                              user.profile.toString(),
                              fit: BoxFit.cover,
                              width: 200,
                              height: 200,
                            )
                          : const Icon(
                              Iconsax.user,
                              color: TarotColors.white,
                              size: 70,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Sizedbox
        const SizedBox(height: TarotSizes.spaceBtwItems / 2),

        // Custom Policy Widget
        const CustomPolicyWidget(),
      ],
    );
  }
}
