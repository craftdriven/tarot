// ignore_for_file: unnecessary_null_comparison

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/models/feedback_and_support_model.dart';
import 'package:tarrot/resources/constants/style.dart';
import 'package:tarrot/views/admin/payment_view/widgets/custom_user_details_payment.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/service/service_constants.dart';

class AdminFeedbackAndRatingView extends StatefulWidget {
  const AdminFeedbackAndRatingView({super.key});

  @override
  State<AdminFeedbackAndRatingView> createState() =>
      _AdminFeedbackAndRatingViewState();
}

class _AdminFeedbackAndRatingViewState
    extends State<AdminFeedbackAndRatingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        title: const Text(
          "Feedback & Rating",
          style: TarotStyle.textTarot,
        ),
        centerTitle: true,
        backgroundColor: TarotColors.containerColor,
        leading: IconButton(
          icon: const Icon(
            Iconsax.arrow_left,
            color: TarotColors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        color: TarotColors.containerColor,
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<QuerySnapshot>(
                  future: firestore.collection('feedback').get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else {
                      if (snapshot.hasData) {
                        QuerySnapshot querySnapshot = snapshot.data!;
                        List<DocumentSnapshot> documents = querySnapshot.docs;
                        List<FeedbackAndSupportModel> users = documents
                            .map((doc) => FeedbackAndSupportModel.fromJson(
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
                              onTap: () {},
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
                                            // PHONE - EMAIL
                                            CustomUserDetailsPayment(
                                              titleValue:
                                                  users[index].email == null
                                                      ? "Phone"
                                                      : "Email",
                                              title: users[index].email == null
                                                  ? users[index]
                                                      .phone
                                                      .toString()
                                                  : users[index]
                                                      .email
                                                      .toString(),
                                            ),

                                            // SIZEDBOX
                                            const SizedBox(height: 4),

                                            //  PHONE
                                            CustomUserDetailsPayment(
                                              title:
                                                  users[index].phone.toString(),
                                              titleValue: "Phone",
                                            ),

                                            // SIZEDBOX
                                            const SizedBox(height: 4),

                                            // MESSAGE
                                            CustomUserDetailsPayment(
                                              title: users[index]
                                                  .suggestion
                                                  .toString(),
                                              titleValue: "Message",
                                            ),
                                          ],
                                        ),
                                      ),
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
