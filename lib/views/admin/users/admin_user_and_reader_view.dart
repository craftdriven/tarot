import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tarrot/resources/constants/colors.dart';

import '../../../common/widgets/custom_arc_180_painter.dart';
import '../../../models/user_model.dart';
import '../../../resources/service/service_constants.dart';
import 'widgets/custom_admin_dialog.dart';

class AdminTarotUserAndReaderView extends StatelessWidget {
  final String value;
  const AdminTarotUserAndReaderView({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);

    String cond = (value == "Tarot Students" ? "users" : "reader");

    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 80),
            SizedBox(
              height: 100,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  SizedBox(
                    width: media.width * 0.5,
                    height: 200,
                    child: CustomPaint(
                      painter: CustomArc180Painter(
                        end: 50,
                        width: 12,
                        bgWidth: 8,
                        drwArc: [
                          ArcValueModel(
                            color: TarotColors.secondaryg,
                            value: 20,
                          ),
                          ArcValueModel(
                            color: TarotColors.secondary,
                            value: 45,
                          ),
                          ArcValueModel(
                            color: TarotColors.primary10,
                            value: 70,
                          )
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      const Text(
                        'Tarot',
                        style: TextStyle(
                          color: TarotColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        cond == "reader" ? "Readers" : "Students",
                        style: TextStyle(
                          color: TarotColors.grey30,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            // SIZEDBOX
            const SizedBox(height: 5),

            Expanded(
              child: FutureBuilder(
                future: firestore.collection('users').get(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: TarotColors.textWhite,
                      ),
                    );
                  } else {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        itemCount: snapshot.data!.docs.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (BuildContext context, int index) {
                          DocumentSnapshot documentSnapshot =
                              snapshot.data!.docs[index];
                          UserModel user = UserModel.fromMap(
                              documentSnapshot.data() as Map<String, dynamic>);

                          if (user.userType == cond) {
                            return const SizedBox();
                          } else {
                            // Tarot Card Readers
                            return InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return CustomAdminDialog(user: user);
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
                                              user.name.toString(),
                                              style: TextStyle(
                                                color: TarotColors.grey30,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              user.email == null
                                                  ? "Phone"
                                                  : "Email",
                                              style: const TextStyle(
                                                color: TarotColors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              user.email == null
                                                  ? user.phone.toString()
                                                  : user.email.toString(),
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
                          }
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return const Text('Unknown Error');
                    }
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
