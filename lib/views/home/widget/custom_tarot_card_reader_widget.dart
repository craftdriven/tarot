import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/models/user_model.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/constants/text_constants.dart';
import '../../../view_model/commom_view_model/selected_tab_view_model.dart';
import 'custom_profile_with_rating_widget.dart';

class CustumTarotcardReadersWidget extends StatelessWidget {
  final UserModel user;
  const CustumTarotcardReadersWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: TarotColors.textWhite,
        ),
        color: TarotColors.containerColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tarot Reader Profile
          ProfileWithRatingWidget(
            user: user,
            profileIcon: Icons.person,
            ratingValue: 5,
          ),

          // Sizedbox
          const SizedBox(height: 5),

          // Tarot Reader Text
          Text(
            user.name.toString().toUpperCase(),
            style: const TextStyle(
              color: TarotColors.textWhite,
              fontFamily: 'Tarot-Serif',
              fontSize: 14,
            ),
          ),

          // Sizedbox
          const SizedBox(height: 5),

          // Tarot Reader Price Text
          Text(
            "${user.price ?? '0'}\$",
            style: const TextStyle(
              color: TarotColors.textWhite,
              fontFamily: 'Tarot-Serif',
              fontSize: 14,
            ),
          ),

          Consumer<SelectedTabViewModel>(
            builder: (context, value, child) {
              return MaterialButton(
                onPressed: () async {
                  String currentUser = FirebaseAuth.instance.currentUser!.uid;
                  QuerySnapshot q = await FirebaseFirestore.instance
                      .collection("chats")
                      .where(
                    "users",
                    arrayContains: [currentUser, user.uid],
                  ).get();

                  if (q.docs.isEmpty) {
                    // Create a new Chat
                    Map<String, dynamic> chat = {
                      'users': [
                        currentUser,
                        user.uid,
                      ],
                      'recent_text': "Hi",
                      'name': user.name,
                    };
                    await FirebaseFirestore.instance
                        .collection("chats")
                        .add(chat)
                        .then((value) => {});
                    value.changeTab(3);
                  } else {
                    // continue new chat

                    value.changeTab(3);
                  }
                },
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                color: TarotColors.textWhite,
                child: const Text(
                  TarotText.tarotConnect,
                  style: TextStyle(
                    fontFamily: 'Tarot-Var',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
