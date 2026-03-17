import 'package:flutter/material.dart';

import '../../../common/widgets/custom_cache_image_widget.dart';
import '../../../models/cards_model.dart';
import '../../../resources/constants/colors.dart';
import '../../../resources/service/service_constants.dart';
import '../details_screen.dart';

class CardGirdView extends StatelessWidget {
  const CardGirdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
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
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10.0,
                    mainAxisSpacing: 10.0,
                    childAspectRatio: 163 / 246,
                  ),
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (BuildContext context, int index) {
                    final cardsData = snapshot.data!.docs[index];
                    CardsModel cards = CardsModel.fromMap(cardsData.data());
                    return GestureDetector(
                      onTap: () {
                        // Navigate to the DetailScreen and pass the card data
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailScreen(card: cards),
                          ),
                        );
                      },
                      child: CustomCacheImageWidget(
                        imageHeight: 140,
                        imagewidth: 120,
                        imageUrl: cards.url.toString(),
                        fit: BoxFit.fill,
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
    );
  }
}
