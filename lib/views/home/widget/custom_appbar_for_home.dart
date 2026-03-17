import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/models/user_model.dart';

import '../../../resources/service/service_constants.dart';
import '/common/widgets/app_logo_widget.dart';
import '/resources/constants/colors.dart';
import '/resources/constants/text_constants.dart';

class CustomAppBarForHome extends StatelessWidget {
  const CustomAppBarForHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //Tarot App Logo
          const AppLogoWidget(logoSize: 45),

          // Tarot Welcome Text
          const Text(
            TarotText.welcomeForHome,
            style: TextStyle(
              color: TarotColors.textWhite,
              fontFamily: 'Tarot-Serif',
              fontSize: 20,
            ),
          ),

          // User Profile Info
          FutureBuilder(
            future: firestore
                .collection('users')
                .doc(FirebaseAuth.instance.currentUser!.uid.toString())
                .get(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: TarotColors.textWhite,
                      width: 0.4,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: const EdgeInsets.all(3),
                  child: CircleAvatar(
                    radius: 19,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: const Icon(
                        Iconsax.user,
                        color: TarotColors.white,
                        size: 70,
                      ),
                    ),
                  ),
                );
              } else {
                if (snapshot.hasData) {
                  DocumentSnapshot documentSnapshot = snapshot.data!;
                  UserModel user = UserModel.fromMap(
                      documentSnapshot.data() as Map<String, dynamic>);
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: TarotColors.textWhite,
                        width: 0.4,
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    padding: const EdgeInsets.all(3),
                    child: CircleAvatar(
                      radius: 19,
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
                  );
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else {
                  return const Text('Unknown Error');
                }
              }
            },
          ),

          // Tarot User Profile Image
          // Container(
          //   decoration: BoxDecoration(
          //     border: Border.all(
          //       color: TarotColors.textWhite,
          //       width: 0.4,
          //     ),
          //     borderRadius: BorderRadius.circular(50),
          //   ),
          //   padding: const EdgeInsets.all(3),
          //   child: CircleAvatar(
          //     radius: 19,
          //     child: ClipOval(
          //         child: Container(
          //       decoration: const BoxDecoration(
          //         image: DecorationImage(
          //           image: AssetImage(dummyUser),
          //           fit: BoxFit.cover,
          //         ),
          //       ),
          //     )),
          //   ),
          // ),
        ],
      ),
    );
  }
}
