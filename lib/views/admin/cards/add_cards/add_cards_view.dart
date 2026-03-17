import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:provider/provider.dart';
import 'package:tarrot/models/cards_model.dart';

import '../../../../resources/constants/colors.dart';
import '/resources/constants/sizes.dart';
import '/resources/constants/style.dart';
import '/resources/constants/text_constants.dart';
import '/view_model/card_view_model.dart';
import '/widgets/custom_btn.dart';
import '/widgets/custom_textform_field.dart';

class AddCardsView extends StatefulWidget {
  final CardsModel card;
  const AddCardsView({super.key, required this.card});

  @override
  State<AddCardsView> createState() => _AddCardsViewState();
}

class _AddCardsViewState extends State<AddCardsView> {
  late TextEditingController cardTitle;
  late TextEditingController cardDescription;

  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    if (widget.card.title != null) {
      cardTitle = TextEditingController(text: widget.card.title);
      cardDescription =
          TextEditingController(text: widget.card.description.toString());
    } else {
      cardTitle = TextEditingController();
      cardDescription = TextEditingController();
    }

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersive,
      overlays: SystemUiOverlay.values,
    );
    cardDescription.dispose();
    cardTitle.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.card.title != null ? "Edit Cards" : "Add Cards",
          style: TarotStyle.textTarot,
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: TarotColors.white,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: TarotColors.containerColor,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: ListView(
              children: [
                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 4),

                // TAROT DESCRIPTION
                Text(
                  TarotText.tarotCardDescrip,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: TarotColors.textWhite.withOpacity(0.6),
                    fontFamily: 'Tarot-Serif',
                    fontSize: 14,
                  ),
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 4),

                // TAROT IMAGE INSTRUCTIONS
                Text(
                  TarotText.cardInstruc,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: TarotColors.textWhite.withOpacity(0.6),
                    fontFamily: 'Tarot-Serif',
                    fontSize: 14,
                  ),
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 5),

                Consumer<CardViewModel>(
                  builder: (context, value, child) {
                    return InkWell(
                      onTap: value.getImageFromGallery,
                      child: Container(
                        height: 200,
                        width: 200,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: TarotColors.white,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: value.image != null
                              ? Image.file(value.image!.absolute)
                              : widget.card.url != null
                                  ? Image.network(widget.card.url.toString())
                                  : const Icon(
                                      Iconsax.image,
                                      color: TarotColors.white,
                                      size: 70,
                                    ),
                        ),
                      ),
                    );
                  },
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 2),

                // TAROT TITLE
                const Text("Card Title", style: TarotStyle.textTarot),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 4),

                // CARD TITLE FIELD
                CustomTextFormField(
                  labelText: 'Card Title',
                  prefixIcon: Iconsax.information,
                  textEditingController: cardTitle,
                  hintText: 'Card Title',
                  validator: (v) {
                    return null;
                  },
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 3),

                // TAROT DESCRIPTION
                const Text("Card Description", style: TarotStyle.textTarot),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 4),

                TextFormField(
                  controller: cardDescription,
                  maxLines: 8,
                  style: TarotStyle.textTarot,
                  decoration: InputDecoration(
                    hintText: "Card Description",
                    hintStyle: TarotStyle.textTarot
                        .copyWith(color: TarotColors.textSecondary),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: TarotColors.textWhite,
                      ),
                    ),
                    enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: TarotColors.textWhite,
                      ),
                    ),
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                        color: TarotColors.textWhite,
                      ),
                    ),
                  ),
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 2),

                // SUBMIT TAROT CARDS
                Consumer<CardViewModel>(
                  builder: (context, cardViewModel, _) {
                    return CustomButton(
                      ontap: () async {
                        if (cardDescription.text == "" &&
                            cardTitle.text == "") {
                          return;
                        }

                        String title = cardTitle.text;
                        String description = cardDescription.text;

                        if (!cardViewModel.isLoading) {
                          if (cardViewModel.image != null) {
                            await cardViewModel
                                .uploadImageToFirebase(
                              cardViewModel.image!,
                              title,
                              description,
                            )
                                .then((value) {
                              cardTitle.clear();
                              cardDescription.clear();
                              Navigator.pop(context);
                            });
                          } else if (widget.card.title != null &&
                              cardViewModel.image == null) {
                            if (widget.card.title != title ||
                                widget.card.description != description) {
                              CardsModel newCard = CardsModel(
                                description: description,
                                id: widget.card.id,
                                timestamp: widget.card.timestamp,
                                title: title,
                                url: widget.card.url,
                              );

                              await cardViewModel
                                  .updateCards(newCard)
                                  .then((value) {
                                cardTitle.clear();
                                cardDescription.clear();
                                Navigator.pop(context);
                              });
                            } else {
                              Navigator.pop(context);
                            }
                          }
                        }
                      },
                      btnRadius: 50,
                      btnHeight: 45,
                      btnText: cardViewModel.isLoading
                          ? 'Uploading...'
                          : widget.card.title != null
                              ? "Update"
                              : "Submit",
                    );
                  },
                ),

                // SIZEDBOX
                const SizedBox(height: TarotSizes.appBarHeight / 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
