import 'package:flutter/material.dart';
import 'package:tarrot/resources/constants/colors.dart';

import 'widgets/different_app_purchases.dart';
import 'widgets/purchase_app_logo_widget.dart';

class InAppPurchaseView extends StatelessWidget {
  const InAppPurchaseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      body: SafeArea(
        child: Column(
          children: [
            // SIZEDBOX
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  color: TarotColors.white,
                ),
              ),
            ),

            // SIZEDBOX
            const SizedBox(height: 20),

            // PURCHASE APP LOGO WIDGET
            const PurchaseAppLogoWidget(),

            // SIZEDBOX
            const SizedBox(height: 25),

            // DIFFERENT APP PURCHASES
            const DifferentAppPurchases(),

            // COVER EMPTY SPACE
            const Spacer(),

            // SIZEDBOX
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
