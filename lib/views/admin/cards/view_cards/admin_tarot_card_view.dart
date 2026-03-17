import 'package:flutter/material.dart';
import 'package:tarrot/resources/constants/colors.dart';
import 'package:tarrot/resources/constants/style.dart';
import 'package:tarrot/utils/route/routes_name.dart';

import '../../../../common/widgets/custom_cache_image_widget.dart';
import '../../../../models/cards_model.dart';
import '../../../../resources/service/service_constants.dart';
import '../../../card_screen/details_screen.dart';
import '../add_cards/add_cards_view.dart';

class AdminTarotCardView extends StatelessWidget {
  const AdminTarotCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TarotColors.containerColor,
      appBar: AppBar(
        backgroundColor: TarotColors.containerColor,
        title: const Text(
          "Tarot Cards",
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
        actions: [
          IconButton(
            icon: const Icon(
              Icons.add,
              color: TarotColors.white,
            ),
            onPressed: () {
              Navigator.pushNamed(context, RouteName.addCardView);
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          // Add the CardGirdView widget
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: FutureBuilder(
                future: firestore.collection('cards').get(),
                builder: (BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: TarotColors.textWhite,
                      ),
                    );
                  } else {
                    if (snapshot.hasData) {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 163 / 246,
                        ),
                        itemCount: snapshot.data!.docs.length,
                        itemBuilder: (BuildContext context, int index) {
                          final cardsData = snapshot.data!.docs[index];
                          CardsModel cards =
                              CardsModel.fromMap(cardsData.data());
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailScreen(card: cards),
                                ),
                              );
                            },
                            child: SizedBox(
                              height: 200,
                              width: 120,
                              child: Column(
                                children: [
                                  Expanded(
                                    child: CustomCacheImageWidget(
                                      imageHeight: 140,
                                      imagewidth: 200,
                                      imageUrl: cards.url.toString(),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AddCardsView(card: cards),
                                              ),
                                            );
                                          },
                                          child: const Icon(
                                            Icons.edit,
                                            color: TarotColors.white,
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    DetailScreen(card: cards),
                                              ),
                                            );
                                          },
                                          child: const Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else {
                      return const Text('Unknown Error');
                    }
                  }
                }),
          )
        ],
      ),
    );
  }
}
