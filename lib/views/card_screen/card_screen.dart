// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:tarrot/common/widgets/app_logo_widget.dart';
import 'package:tarrot/resources/constants/colors.dart';
import 'package:tarrot/resources/constants/text_constants.dart';

import 'widgets/card_girdview.dart';

class CardView extends StatefulWidget {
  const CardView({super.key});

  @override
  _CardViewState createState() => _CardViewState();
}

class _CardViewState extends State<CardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Set the background color to the gradient color
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: ListView(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

                // Add a row to display the back button, title, and logo
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                    const Text(
                      TarotText.tarrotCard,
                      style: TextStyle(
                        color: TarotColors.textWhite,
                        fontFamily: 'Tarot-Serif',
                        fontSize: 20,
                      ),
                    ),
                    const AppLogoWidget(logoSize: 45),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Add a column to display the title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      TarotText.tarrotCardChoose,
                      style: TextStyle(
                        color: TarotColors.textWhite,
                        fontFamily: 'Tarot-Serif',
                        fontSize: 20,
                      ),
                    ),

                    // Add a SizedBox to add space between message
                    SizedBox(height: 10),
                    Text(
                      TarotText.tarrotCardMessage,
                      style: TextStyle(
                        color: TarotColors.textWhite,
                        fontFamily: 'Tarot-Serif',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Add the CardGirdView widget
              const CardGirdView(),
            ],
          ),
        ),
      ),
    );
  }
}
