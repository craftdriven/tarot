// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../models/user_model.dart';
import '../../../resources/constants/colors.dart';
import '../../../resources/constants/sizes.dart';
import '../../../resources/constants/style.dart';
import '../../../resources/service/service_constants.dart';
import '../../../widgets/custom_btn.dart';
import '/data/network_service.dart';
import '/utils/route/routes_name.dart';
import 'widgets/custom_profile_info.dart';
import 'widgets/custom_social_btn_for_home.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: ListView(
            children: [
              // Sizedbox
              const SizedBox(height: TarotSizes.spaceBtwItems / 2),

              // User Profile Info
              FutureBuilder(
                future: firestore
                    .collection('users')
                    .doc(FirebaseAuth.instance.currentUser!.uid.toString())
                    .get(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: TarotColors.textWhite,
                      ),
                    );
                  } else if (!snapshot.hasData || !snapshot.data!.exists) {
                    return const Center(
                      child: Text(
                        'User data not found',
                        style: TarotStyle.textTarot,
                      ),
                    );
                  } else {
                    if (snapshot.hasData) {
                      DocumentSnapshot documentSnapshot = snapshot.data!;
                      UserModel user = UserModel.fromMap(
                          documentSnapshot.data() as Map<String, dynamic>);
                      return CustomProfileInfo(user: user);
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return const Text('Unknown Error');
                    }
                  }
                },
              ),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.spaceBtwItems * 2),

              // LOGOUT BUTTON
              CustomButton(
                ontap: () async {
                  bool isGoogleLoggedIn = GoogleSignIn().currentUser != null;
                  if (isGoogleLoggedIn) {
                    await NetworkService().handleSignOut();
                  } else {
                    await NetworkService().signOut();
                  }

                  Navigator.pushReplacementNamed(context, RouteName.login);
                },
                btnRadius: 50,
                btnHeight: 45,
                btnText: "Logout",
              ),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.spaceBtwItems * 2),

              // FOLLOW US TEXT
              const Align(
                alignment: Alignment.center,
                child: Text(
                  "Follow us on",
                  style: TarotStyle.textTarot,
                ),
              ),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.spaceBtwItems / 3),

              // CUSTOM SOCIAL BUTTON FOR HOME
              const CustomSocialButtomForHome(),

              // SIZEBOX
              const SizedBox(height: TarotSizes.spaceBtwItems * 2),

              // APP VERSION
              Text(
                "App version 1.0",
                textAlign: TextAlign.center,
                style: TarotStyle.textTarot.copyWith(
                  color: TarotColors.textSecondary,
                ),
              ),

              // SIZEBOX
              const SizedBox(height: TarotSizes.spaceBtwItems / 2),
            ],
          ),
        ),
      ),
    );
  }
}
