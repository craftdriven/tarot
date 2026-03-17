// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:tarrot/common/widgets/custom_cache_image_widget.dart';
import 'package:tarrot/models/cards_model.dart';
import 'package:tarrot/resources/constants/colors.dart';
import 'package:tarrot/resources/constants/sizes.dart';
import 'package:tarrot/resources/constants/style.dart';

import '../../../common/widgets/cutom_appbar.dart';

class CardsInfoView extends StatefulWidget {
  final CardsModel cardsModel;
  const CardsInfoView({super.key, required this.cardsModel});

  @override
  _CardsInfoViewState createState() => _CardsInfoViewState();
}

class _CardsInfoViewState extends State<CardsInfoView> {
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
              // APPBAR LOGO
              const CustomAppBar(),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.appBarHeight / 4),

              // TITLE CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  widget.cardsModel.title.toString(),
                  style: const TextStyle(
                    color: TarotColors.textWhite,
                    fontFamily: 'Tarot-Serif',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.appBarHeight / 4),

              // Image
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: CustomCacheImageWidget(
                  imageUrl: widget.cardsModel.url.toString(),
                  imageHeight: 400,
                  imagewidth: 400,
                  fit: BoxFit.fill,
                ),
              ),

              // SIZEDBOX
              const SizedBox(height: TarotSizes.appBarHeight / 4),

              // DESCRIPTION CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  widget.cardsModel.description.toString(),
                  textAlign: TextAlign.justify,
                  style: TarotStyle.textTarot,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
