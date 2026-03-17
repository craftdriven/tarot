import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/resources/constants/style.dart';

import '../../common/widgets/app_logo_widget.dart';
import '../../resources/constants/colors.dart';

class ChatUserView extends StatefulWidget {
  final DocumentSnapshot doc;
  const ChatUserView({super.key, required this.doc});

  @override
  State<ChatUserView> createState() => _ChatUserViewState();
}

class _ChatUserViewState extends State<ChatUserView> {
  late TextEditingController messageController;

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    messageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Sizedbox
              const SizedBox(height: 10),

              // Tarot Custom AppBar

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //Tarot App Logo
                  const AppLogoWidget(logoSize: 40),

                  // Tarot Welcome Text
                  Text(
                    widget.doc['name'].toString().toUpperCase(),
                    style: const TextStyle(
                      color: TarotColors.textWhite,
                      fontFamily: 'Tarot-Serif',
                      fontSize: 20,
                    ),
                  ),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Iconsax.video,
                          color: TarotColors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Iconsax.call,
                          color: TarotColors.white,
                        ),
                      ),
                    ],
                  )
                ],
              ),

              // Sizedbox
              const SizedBox(height: 15),
              Expanded(
                child: StreamBuilder(
                  stream: widget.doc.reference
                      .collection("messages")
                      .orderBy('time')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      if (snapshot.data?.docs.isEmpty ?? true) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: TarotColors.white,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "Your messages are End to End Encrypted,\n No one can read your messages except\n you and the person you are in contact",
                                textAlign: TextAlign.center,
                                maxLines: 4,
                                style: TarotStyle.textTarot,
                              ),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.all(12.0),
                        itemCount: snapshot.data?.docs.length ?? 0,
                        itemBuilder: (context, index) {
                          DocumentSnapshot mesg = snapshot.data!.docs[index];
                          if (mesg['uid'] ==
                              FirebaseAuth.instance.currentUser!.uid) {
                            // MY MESSAGE
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.7,
                                  margin: const EdgeInsets.only(bottom: 8.0),
                                  padding: const EdgeInsets.all(8.0),
                                  decoration: BoxDecoration(
                                    color: Colors.indigo.shade100,
                                    borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(12),
                                      topLeft: Radius.circular(12),
                                      bottomRight: Radius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    mesg['message'].toString(),
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            // OTHER PERSON MESSAGE
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.7,
                                  padding: const EdgeInsets.all(8.0),
                                  margin: const EdgeInsets.only(bottom: 8.0),
                                  decoration: BoxDecoration(
                                    color: Colors.blueAccent.shade100,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    mesg['message'].toString(),
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }
                        },
                      );
                    } else {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: messageController,
                        style: TarotStyle.textTarot,
                        decoration: InputDecoration(
                          hintText: "Say hi!",
                          hintStyle: TarotStyle.textTarot,
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            splashRadius: 20,
                            onPressed: () async {
                              if (messageController.text.isEmpty) {
                                return;
                              }
                              await widget.doc.reference
                                  .collection("messages")
                                  .add({
                                'time': DateTime.now(),
                                'uid': FirebaseAuth.instance.currentUser!.uid,
                                'message': messageController.text.toString(),
                              });

                              await widget.doc.reference.update({
                                'recent_text':
                                    messageController.text.toString(),
                              });

                              messageController.clear();
                            },
                            icon: const CircleAvatar(
                              child: Icon(
                                Icons.send_outlined,
                                color: TarotColors.containerColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
