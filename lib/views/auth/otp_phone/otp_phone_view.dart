import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/view_model/auth_view_model.dart';
import 'package:tarrot/views/profile/create_profile/create_profile_view.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/constants/image.dart';
import '../../../resources/constants/sizes.dart';
import '../../../resources/constants/text_constants.dart';
import '/widgets/custom_btn.dart';
import '/widgets/custom_textform_field.dart';

class OtpPhoneView extends StatefulWidget {
  final String verificationId;
  final String phoneNumber;
  const OtpPhoneView({
    super.key,
    required this.verificationId,
    required this.phoneNumber,
  });

  @override
  State<OtpPhoneView> createState() => _OtpPhoneViewState();
}

class _OtpPhoneViewState extends State<OtpPhoneView> {
  late TextEditingController otpController;

  @override
  void initState() {
    super.initState();
    otpController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    otpController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(gradient: TarotColors.tarotAppThemeColor),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // APP LOGO
            Image.asset(
              loginImage,
              height: TarotSizes.productItemHeight,
            ),

            const SizedBox(height: TarotSizes.buttonHeight * 2),

            // WELCOME TEXT
            const Text(
              TarotText.phoneViewMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: TarotColors.textSecondary,
                fontSize: TarotSizes.fontSizeMd,
                fontFamily: "Tarot-Alientz",
              ),
            ),

            const SizedBox(height: TarotSizes.buttonHeight * 2),
            // Phone
            CustomTextFormField(
              labelText: 'OTP',
              keyboardType: TextInputType.number,
              prefixIcon: Iconsax.code,
              textEditingController: otpController,
              hintText: 'OTP',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your OTP';
                }
                return null;
              },
            ),

            // Sizedbox
            const SizedBox(height: 30),

            // Custom Buttom
            Consumer<AuthViewModel>(
              builder: (context, value, child) {
                return CustomButton(
                  btnText: 'Verfiy',
                  btnRadius: 50,
                  btnHeight: 45,
                  loading: value.updateAccountbtn,
                  ontap: () async {
                    if (otpController.text.isNotEmpty) {
                      // value.verifyOTP(
                      //   otp: otpController.text.toString(),
                      //   phoneNumber: widget.verificationId.toString(),
                      //   verificationId: widget.phoneNumber.toString(),
                      // );\

                      try {
                        PhoneAuthCredential credential =
                            PhoneAuthProvider.credential(
                          verificationId: widget.verificationId,
                          smsCode: otpController.text.toString(),
                        );

                        FirebaseAuth.instance
                            .signInWithCredential(credential)
                            .then(
                              (value) => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const CreateProfileView(),
                                ),
                              ),
                            );
                      } catch (e) {
                        log(e.toString());
                      }
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
