import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/view_model/commom_view_model/selected_tab_view_model.dart';

import '../../common/widgets/custom_seperate_widget.dart';
import '../../models/user_model.dart';
import '../../resources/constants/colors.dart';
import '../../resources/constants/sizes.dart';
import '../../resources/service/service_constants.dart';
import '../../zigo/zigo_video_view.dart';
import '/common/widgets/custom_material_button.dart';
import 'widgets/custom_card_tarot_type.dart';
import 'widgets/profile_container_widget.dart';
import 'widgets/t_search_profile_widget.dart';

class SearchProfileView extends StatefulWidget {
  const SearchProfileView({super.key});

  @override
  State<SearchProfileView> createState() => _SearchProfileViewState();
}

class _SearchProfileViewState extends State<SearchProfileView> {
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
              const SizedBox(height: 10),

              // Tarot Custom AppBar
              const TarotSearchProfileWidget(),

              // Sizedbox
              const SizedBox(height: 15),

              // Tarot Cards

              FutureBuilder(
                future: firestore.collection('users').get(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: TarotColors.textWhite,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return const Center(
                      child: Text(
                        'No User',
                        style: TextStyle(
                          color: TarotColors.textWhite,
                        ),
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Text(
                        'No profiles found.',
                        style: TextStyle(color: TarotColors.textWhite),
                      ),
                    );
                  } else {
                    if (snapshot.hasData) {
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        itemBuilder: (context, index) {
                          DocumentSnapshot documentSnapshot =
                              snapshot.data!.docs[index];
                          UserModel user = UserModel.fromMap(
                              documentSnapshot.data() as Map<String, dynamic>);
                          return Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: TarotColors.textWhite),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            padding: const EdgeInsets.only(
                              top: 8,
                              left: 8,
                              right: 8,
                            ),
                            height: 200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ProfileContainerWidget(
                                      user: user,
                                      ratingValue: 5,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          user.name?.toString() ?? 'N/A',
                                          style: const TextStyle(
                                            color: TarotColors.textWhite,
                                            fontFamily: 'Tarot-Serif',
                                            fontSize: 14,
                                          ),
                                        ),
                                        const CustomCardTypeWidget(
                                          cardText: 'Consultant',
                                          icon: Iconsax.note,
                                        ),
                                        CustomCardTypeWidget(
                                          cardText:
                                              'Native ${user.language ?? 'English'}',
                                          icon: Iconsax.language_square,
                                        ),
                                        CustomCardTypeWidget(
                                          cardText: user.experience ?? '0',
                                          icon: Iconsax.calendar,
                                        ),
                                        CustomCardTypeWidget(
                                          cardText: '${user.price ?? '0'}\$',
                                          icon: Iconsax.dollar_circle,
                                        )
                                      ],
                                    ),
                                    const Icon(
                                      Iconsax.verify,
                                      color: TarotColors.textWhite,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Consumer<SelectedTabViewModel>(
                                      builder: (context, value, child) {
                                        return CustomMaterialButton(
                                          btnText: 'Chat',
                                          onPressed: () async {
                                            String currentUser = FirebaseAuth
                                                .instance.currentUser!.uid;
                                            QuerySnapshot q =
                                                await FirebaseFirestore.instance
                                                    .collection("chats")
                                                    .where(
                                              "users",
                                              arrayContains: [
                                                currentUser,
                                                user.uid
                                              ],
                                            ).get();

                                            DocumentSnapshot currentUserData =
                                                await FirebaseFirestore.instance
                                                    .collection("users")
                                                    .doc(currentUser)
                                                    .get();

                                            Map<String, dynamic> currentUSe =
                                                currentUserData.data()
                                                    as Map<String, dynamic>;

                                            if (q.docs.isEmpty) {
                                              // Create a new Chat
                                              Map<String, dynamic> chat = {
                                                'users': [
                                                  currentUser,
                                                  user.uid,
                                                ],
                                                'recent_text': "Hi",
                                                'sender_Id': currentUser,
                                                'current_user':
                                                    currentUSe['name'],
                                                'name': user.name,
                                              };
                                              await FirebaseFirestore.instance
                                                  .collection("chats")
                                                  .add(chat)
                                                  .then((value) => {});
                                              value.changeTab(2);
                                            } else {
                                              // continue new chat

                                              value.changeTab(2);
                                            }
                                          },
                                        );
                                      },
                                    ),
                                    CustomMaterialButton(
                                      btnText: 'Call',
                                      onPressed: () async {
                                        String currentUser = FirebaseAuth
                                            .instance.currentUser!.uid;
                                        Navigator.of(context)
                                            .push(MaterialPageRoute(
                                          builder: (context) =>
                                              ZigoVideoCallView(
                                            callID: currentUser,
                                            userID: user.uid.toString(),
                                          ),
                                        ));
                                      },
                                    ),
                                    CustomMaterialButton(
                                      btnText: 'Video Call',
                                      onPressed: () {},
                                    ),
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 15),
                            child: const CustomSeperator(color: Colors.grey),
                          );
                        },
                        itemCount: snapshot.data!.docs.length,
                      );
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return const Text('Unknown Error');
                    }
                  }
                },
              ),
              // Sizedbox
              const SizedBox(height: TarotSizes.appBarHeight / 4),
            ],
          ),
        ),
      ),
    );
  }
}
