import 'package:flutter/material.dart';

import '../../../resources/constants/colors.dart';
import '../../../resources/service/service_constants.dart';
import 'widgets/tarot_admin_button.dart';
import 'widgets/tarot_profit_widget.dart';

class AdminView extends StatefulWidget {
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView> {
  bool isSubscription = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      body: Container(
        color: TarotColors.containerColor,
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                  future: firestore.collection('users').get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox();
                    } else {
                      if (snapshot.hasData) {
                        return Column(
                          children: [
                            TarotProfitWidget(
                              students: snapshot.data?.docs.length ?? 0,
                            ),

                            // SIZEDBOX
                            const SizedBox(height: 20),

                            // TAROT ADMIN BUTTON
                            const TarotAdminButton(),

                            // SIZEDBOX
                            const SizedBox(height: 65),
                          ],
                        );
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        return const Text('Unknown Error');
                      }
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
