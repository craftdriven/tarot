import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tarrot/models/user_model.dart';
import 'package:tarrot/resources/constants/style.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/service/service_constants.dart';
import '../users/widgets/custom_admin_dialog.dart';

class BlockAdminView extends StatefulWidget {
  const BlockAdminView({super.key});

  @override
  State<BlockAdminView> createState() => _BlockAdminViewState();
}

class _BlockAdminViewState extends State<BlockAdminView> {
  bool isSubscription = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        title: const Text(
          "Blocked Users",
          style: TarotStyle.textTarot,
        ),
        centerTitle: true,
        backgroundColor: TarotColors.containerColor,
      ),
      body: Container(
        color: TarotColors.containerColor,
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<QuerySnapshot>(
                  future: firestore
                      .collection('users')
                      .where('isBlocked', isEqualTo: true)
                      .get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else {
                      if (snapshot.hasData) {
                        QuerySnapshot querySnapshot = snapshot.data!;
                        List<DocumentSnapshot> documents = querySnapshot.docs;
                        List<UserModel> users = documents
                            .map((doc) => UserModel.fromMap(
                                doc.data() as Map<String, dynamic>))
                            .toList();

                        if (users.isEmpty) {
                          return const Center(
                            child: Text(
                              'No Results',
                              style: TextStyle(
                                color: TarotColors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Tarot-Alientz',
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return CustomAdminDialog(
                                      user: users[index],
                                    );
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: TarotColors.grey70.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              "Name",
                                              style: TextStyle(
                                                color: TarotColors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              users[index].name.toString(),
                                              style: TextStyle(
                                                color: TarotColors.grey30,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              users[index].email == null
                                                  ? "Phone"
                                                  : "Email",
                                              style: const TextStyle(
                                                color: TarotColors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              users[index].email == null
                                                  ? users[index]
                                                      .phone
                                                      .toString()
                                                  : users[index]
                                                      .email
                                                      .toString(),
                                              style: TextStyle(
                                                color: TarotColors.grey30,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: TarotColors.grey30,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        return const Text('Unknown Error');
                      }
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
