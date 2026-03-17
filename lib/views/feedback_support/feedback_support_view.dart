import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/resources/service/service_constants.dart';

import '../../resources/constants/colors.dart';
import '../../resources/constants/style.dart';
import '../../utils/utils.dart';
import '../../view_model/feedback_support_view_model.dart';
import '../../widgets/custom_btn.dart';
import '../../widgets/custom_textform_field.dart';

class FeedbackAndSupportView extends StatelessWidget {
  const FeedbackAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        title: const Text(
          "Feedback & Support",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: TarotColors.containerColor,
      ),
      body: Container(
        color: TarotColors.containerColor,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: ListView(
          children: [
            const Text("Type", style: TarotStyle.textTarot),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Gender Widget
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, values, child) {
                return Row(
                  children: [
                    Radio(
                      value: 'support',
                      groupValue: values.selectedOption,
                      activeColor: TarotColors.white,
                      onChanged: (value) {
                        values.setSelectedGender(value.toString());
                      },
                    ),
                    const Text('Feedback', style: TarotStyle.textTarot),
                    Radio(
                      value: 'feedback',
                      activeColor: TarotColors.white,
                      groupValue: values.selectedOption,
                      onChanged: (value) {
                        values.setSelectedGender(value.toString());
                      },
                    ),
                    const Text('Feedback', style: TarotStyle.textTarot),
                  ],
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Email TextFormField
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomTextFormField(
                  labelText: auth.currentUser!.email.toString(),
                  keyboardType: TextInputType.datetime,
                  enableChanginig: false,
                  textEditingController: value.emailController,
                  prefixIcon: Icons.email,
                  hintText: auth.currentUser!.email.toString(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Email';
                    }
                    return null;
                  },
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Contact Number TextFormField
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomTextFormField(
                  labelText: 'Phone',
                  keyboardType: TextInputType.number,
                  textEditingController: value.phoneController,
                  prefixIcon: Icons.call,
                  hintText: 'Phone',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your contact number';
                    }
                    return null;
                  },
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Contact Number TextFormField
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomTextFormField(
                  labelText: 'Subject',
                  keyboardType: TextInputType.number,
                  textEditingController: value.infoController,
                  prefixIcon: Icons.info,
                  hintText: 'Subject',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Subject';
                    }
                    return null;
                  },
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Issue TextFormField
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomTextFormField(
                  labelText: 'Issue',
                  textEditingController: value.issueController,
                  prefixIcon: Icons.info,
                  hintText: 'Issue',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Issue';
                    }
                    return null;
                  },
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 15),

            // Suggestion Box TextFormField
            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomTextFormField(
                  labelText: 'Suggestion Box',
                  maxLength: 10,
                  textEditingController: value.suggestionController,
                  hintText: 'Suggestion Box',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Suggestion';
                    }
                    return null;
                  },
                );
              },
            ),

            // SIZEDBOX
            const SizedBox(height: 20),

            Consumer<FeedbackAndSupportViewModel>(
              builder: (context, value, child) {
                return CustomButton(
                  ontap: () async {
                    Map<String, dynamic> feedbackData = {
                      'type': value.selectedOption,
                      'email': auth.currentUser!.email.toString(),
                      'phone': value.phoneController.text,
                      'subject': value.infoController.text,
                      'issue': value.issueController.text,
                      'suggestion': value.suggestionController.text,
                    };

                    /// Reference to the Firestore collection 'feedback'
                    CollectionReference feedbackRef =
                        FirebaseFirestore.instance.collection('feedback');

                    // Add a new document with a generated ID
                    await feedbackRef.add(feedbackData).then((_) {
                      Utils.showToast(message: "Feedback is now recorded");
                    }).catchError((error) {
                      log("Error adding feedback: $error");
                    });
                  },
                  btnHeight: 50,
                  btnRadius: 50,
                  btnColor: TarotColors.warning,
                  btnText: "Submit",
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
