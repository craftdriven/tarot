import 'package:flutter/material.dart';
import 'package:tarrot/resources/constants/text_constants.dart';
import 'package:tarrot/views/purchase/tyre_info_view.dart';

class DifferentAppPurchases extends StatelessWidget {
  const DifferentAppPurchases({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      width: double.infinity,
      child: ListView.separated(
        itemCount: 3,
        scrollDirection: Axis.vertical,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) {
          return const SizedBox(height: 10);
        },
        itemBuilder: (BuildContext context, int index) {
          return Container(
            height: 95,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: 20,
            ),
            decoration: BoxDecoration(
              border: Border.all(),
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xff272838),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TyreInfoView(
                      title: TarotText.tyreConst['$index']?['title'].toString(),
                      details: TarotText.tyreConst['$index']!['details']
                          as List<String>,
                    ),
                  ),
                );
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        TarotText.packagesConst[index].toString(),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                          fontFamily: "Tarot-Alientz",
                        ),
                      ),
                      const Text(
                        "Standord Offer",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                          fontFamily: "Tarot-Alientz",
                        ),
                      ),
                      const Text(
                        "2.9\$ per week",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Tarot-Alientz",
                          color: Color(0xffBFDC12),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xffBFDC12),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
