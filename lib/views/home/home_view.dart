import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tarrot/models/cards_model.dart';
import 'package:tarrot/models/user_model.dart';
import 'package:tarrot/resources/constants/sizes.dart';
import 'package:tarrot/resources/constants/style.dart';
import 'package:tarrot/resources/service/service_constants.dart';

import '../../../resources/constants/text_constants.dart';
import '../../resources/constants/colors.dart';
import '../cards/cards/cards_info_view.dart';
import 'widget/custom_appbar_for_home.dart';
import 'widget/custom_tarot_card_reader_widget.dart';
import 'widget/recommend_tarot_card_widget.dart';
import 'widget/tarot_card_profile_widget.dart';
import 'widget/tarot_feature_widget.dart';
import 'widget/tarot_service_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: TarotColors.tarotAppThemeColor,
        ),
        child: SafeArea(
          child: ListView(
            children: [
              // Sizedbox
              const SizedBox(height: 10),

              // Tarot Custom AppBar
              const CustomAppBarForHome(),

              // Sizedbox
              const SizedBox(height: 8),

              // Tarot Daily Text
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  TarotText.dailyTarot,
                  style: TarotStyle.textTarot.copyWith(
                    fontSize: 20,
                  ),
                ),
              ),

              // Sizedbox
              const SizedBox(height: 8),

              // Tarot Home Slogan
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  TarotText.homeSlogan,
                  style: TarotStyle.textTarot,
                ),
              ),

              // Sizedbox
              const SizedBox(height: 8),

              // Tarot Service Text
              const TarotServiceWidget(),

              // Sizedbox
              const SizedBox(height: 4),

              SizedBox(
                height: 220,
                width: double.infinity,
                child: FutureBuilder(
                  future: firestore.collection('cards').get(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: TarotColors.textWhite,
                        ),
                      );
                    } else {
                      if (snapshot.hasData) {
                        return ListView.builder(
                          itemCount: snapshot.data!.docs.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            final cardsData = snapshot.data!.docs[index];
                            CardsModel cards =
                                CardsModel.fromMap(cardsData.data());
                            return GestureDetector(
                              onTap: () {
                                // MOVE TO ANOTHER SCREEN
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) {
                                      return CardsInfoView(cardsModel: cards);
                                    },
                                  ),
                                );
                              },
                              child: TarotCardProfileWidget(cards: cards),
                            );
                          },
                        );
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        return const Text('Unknown Error');
                      }
                    }
                  },
                ),
              ),

              // Tarot Service Text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  TarotText.tarotServiceText,
                  style: TarotStyle.textTarot.copyWith(
                    color: TarotColors.textSecondary,
                  ),
                ),
              ),

              // Sizedbox
              const SizedBox(height: TarotSizes.appBarHeight / 4),

              // Tarot Features Call, Video, Message , Infor
              const TarotFeatureWidget(),

              // Sizedbox
              const SizedBox(height: 8),

              // Recommended Tarot Card Readers
              const RecommendTarotCardReader(),

              // Sizedbox
              const SizedBox(height: 8),

              SizedBox(
                  // margin: const EdgeInsets.only(left: 10),
                  height: 220,
                  child: FutureBuilder(
                    future: firestore.collection('users').get(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: TarotColors.textWhite,
                          ),
                        );
                      } else {
                        if (snapshot.hasData) {
                          return ListView.separated(
                            separatorBuilder: (context, index) {
                              return const SizedBox(width: 8);
                            },
                            itemCount: snapshot.data!.docs.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (BuildContext context, int index) {
                              DocumentSnapshot documentSnapshot =
                                  snapshot.data!.docs[index];
                              UserModel user = UserModel.fromMap(
                                  documentSnapshot.data()
                                      as Map<String, dynamic>);

                              if (user.userType != "user" &&
                                  user.userType != "reader") {
                                return const SizedBox();
                              } else {
                                // Tarot Card Readers
                                return CustumTarotcardReadersWidget(user: user);
                              }
                            },
                          );
                        } else if (snapshot.hasError) {
                          return Text('Error: ${snapshot.error}');
                        } else {
                          return const Text('Unknown Error');
                        }
                      }
                    },
                  )),

              // Sizedbox
              const SizedBox(height: TarotSizes.appBarHeight / 4),
            ],
          ),
        ),
      ),
    );
  }
}
