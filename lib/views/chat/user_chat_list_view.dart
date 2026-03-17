import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tarrot/resources/constants/style.dart';

import '../../resources/constants/colors.dart';
import '../../resources/constants/sizes.dart';
import '../search_profiles/widgets/t_search_profile_widget.dart';
import 'chat_user_view.dart';

class UserChatListView extends StatefulWidget {
  const UserChatListView({super.key});

  @override
  State<UserChatListView> createState() => _UserChatListViewState();
}

class _UserChatListViewState extends State<UserChatListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Sizedbox
              const SizedBox(height: 10),

              // Tarot Custom AppBar
              const TarotSearchProfileWidget(abbBarText: "Chat"),

              // Sizedbox
              const SizedBox(height: 15),

              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("chats")
                      .where("users",
                          arrayContains: FirebaseAuth.instance.currentUser!.uid)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: TarotColors.white,
                        ),
                      );
                    }
                    if (snapshot.hasData) {
                      if (!snapshot.hasData ||
                          snapshot.data?.docs.isEmpty == true) {
                        return const Center(
                          child: Text(
                            "No Chats",
                            style: TarotStyle.textTarot,
                          ),
                        );
                      } else {
                        return ListView.builder(
                          itemCount: snapshot.data?.docs.length ?? 0,
                          itemBuilder: (context, index) {
                            DocumentSnapshot doc = snapshot.data!.docs[index];
                            debugPrint(doc.data().toString());
                            // Handle null values with fallback values
                            String recentText =
                                doc['recent_text'] ?? "No recent messages";

                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Card(
                                elevation: 9,
                                color: TarotColors.containerColor,
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    child: Icon(Icons.person),
                                  ),
                                  subtitle: Text(
                                    recentText,
                                    style: TarotStyle.textTarot,
                                  ),
                                  title: doc['sender_Id'] ==
                                          FirebaseAuth.instance.currentUser!.uid
                                      ? Text(
                                          doc['name'].toString().toUpperCase(),
                                          style: TarotStyle.textTarot,
                                        )
                                      : Text(
                                          doc['current_user']
                                              .toString()
                                              .toUpperCase(),
                                          style: TarotStyle.textTarot,
                                        ),
                                  trailing: const Icon(
                                    Icons.arrow_forward_ios,
                                    color: TarotColors.white,
                                  ),
                                  onTap: () {
                                    // Navigate to the Chat User View
                                    Navigator.push(context, MaterialPageRoute(
                                      builder: (context) {
                                        return ChatUserView(doc: doc);
                                      },
                                    ));
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      }
                    } else {
                      return const Center(
                        child: SizedBox(
                          height: 40,
                          width: 40,
                          child: CircularProgressIndicator(
                            color: TarotColors.white,
                          ),
                        ),
                      );
                    }
                  },
                ),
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
