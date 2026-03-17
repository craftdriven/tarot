import 'package:flutter/material.dart';
import 'package:tarrot/widgets/custom_btn.dart';

import '../../resources/constants/colors.dart';

class TyreInfoView extends StatelessWidget {
  final String? title;
  final List<String>? details;

  const TyreInfoView({
    super.key,
    required this.title,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        backgroundColor: TarotColors.containerColor,
        title: Text(
          title ?? "",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ListView(
            children: [
              // TAROT CARD TITLE TYRE
              Text(
                title ?? "",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              // TAROT CARD DETAILS TYRE
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: details!
                    .map(
                      (detail) => ListTile(
                        title: Text(
                          detail,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),

              // SIZEDBOX
              const SizedBox(height: 10),

              // SUBSCRIBED BUTTON
              CustomButton(
                ontap: () {},
                btnText: "Subscribe",
                btnColor: TarotColors.warning,
                btnHeight: 50,
                btnRadius: 45,
              ),

              // SIZEDBOX
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
