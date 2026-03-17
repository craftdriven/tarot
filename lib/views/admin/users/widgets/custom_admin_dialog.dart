import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../../models/user_model.dart';
import '../../../../resources/constants/colors.dart';
import '../../../../widgets/custom_btn.dart';
import 'custom_dialog_info.dart';

class CustomAdminDialog extends StatelessWidget {
  final UserModel user;

  const CustomAdminDialog({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      backgroundColor: TarotColors.grey70.withOpacity(0.5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 5),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                "assets/images/app_logo.png",
                height: 40,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomDialogInfo(
                  infoTitle: 'Name',
                  infoData: user.name ?? "",
                ),
                CustomDialogInfo(
                  infoTitle: 'Email',
                  infoData: user.email ?? "",
                ),
                CustomDialogInfo(
                  infoTitle: 'Phone',
                  infoData: user.phone ?? "",
                ),
                CustomDialogInfo(
                  infoTitle: 'Role',
                  infoData: user.userType ?? "user",
                ),
                CustomButton(
                  ontap: () async {
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(user.uid)
                        .update({
                      'isBlocked':
                          user.isBlocked != null && user.isBlocked == true
                              ? false
                              : true,
                    });
                  },
                  btnColor: Colors.redAccent,
                  btnHeight: 45,
                  btnText: user.isBlocked != null && user.isBlocked == true
                      ? "Un Block"
                      : "Block",
                ),
                const SizedBox(height: 15),
                CustomButton(
                  ontap: () {
                    Navigator.pop(context);
                  },
                  btnColor: Colors.greenAccent,
                  btnHeight: 45,
                  btnText: "Back",
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
