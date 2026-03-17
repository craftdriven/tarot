import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tarrot/resources/constants/colors.dart';
import 'package:tarrot/resources/constants/style.dart';
import 'package:tarrot/views/admin/payment_view/widgets/custom_user_details_payment.dart';
import 'package:tarrot/widgets/custom_btn.dart';

import '../../../common/widgets/custom_package_card.dart';

class User {
  final String name;
  final String email;
  final String paymentInfo;
  final DateTime paymentDate;
  final String paymentDetails;
  final DateTime expiryDate;

  User({
    required this.name,
    required this.email,
    required this.paymentInfo,
    required this.paymentDate,
    required this.paymentDetails,
    required this.expiryDate,
  });
}

class UserPaymentView extends StatelessWidget {
  const UserPaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<User> users = [
      User(
        name: 'John Doe',
        email: 'johndoe@example.com',
        paymentInfo: 'Credit Card ending in 1234',
        paymentDate: DateTime(2024, 4, 14),
        paymentDetails: 'Subscription renewal',
        expiryDate: DateTime(2025, 4, 14),
      ),
    ];
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        title: const Text(
          'Payment Details',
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
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          final user = users[0];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            color: Colors.blueGrey.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // CUSTOM PACKAGE CARD
                  const CustomPackageCard(),

                  // SizedBox
                  const SizedBox(height: 8),

                  // NAME
                  CustomUserDetailsPayment(
                    title: user.name.toString(),
                    titleValue: 'Name:',
                  ),

                  // SIZEDBOX
                  const SizedBox(height: 5),

                  // EMAIL
                  CustomUserDetailsPayment(
                    title: user.email.toString(),
                    titleValue: 'Email:',
                  ),

                  // SIZEDBOX
                  const SizedBox(height: 5),

                  // PAYMENT INFORMATION
                  CustomUserDetailsPayment(
                    title: user.paymentInfo.toString(),
                    titleValue: 'Payment Information:',
                  ),

                  // SIZEDBOX
                  const SizedBox(height: 5),

                  // PAYMENT DATE
                  CustomUserDetailsPayment(
                    title: user.paymentDate.toString(),
                    titleValue: 'Payment Date:',
                  ),

                  // SIZEDBOX
                  const SizedBox(height: 5),

                  // PAYMENT DETAILS
                  CustomUserDetailsPayment(
                    title: user.paymentDetails,
                    titleValue: 'Payment Details:',
                  ),

                  // SIZEDBOX
                  const SizedBox(height: 5),

                  // EXPIRY DATE
                  CustomUserDetailsPayment(
                    title: user.expiryDate.toString(),
                    titleValue: 'Expiry Date:',
                  ),

                  //  SIZEDBOX
                  const SizedBox(height: 15),

                  // BUTTON
                  CustomButton(
                    ontap: () {},
                    btnRadius: 8,
                    btnHeight: 45,
                    btnColor: Colors.green,
                    btnText: "Contact",
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
