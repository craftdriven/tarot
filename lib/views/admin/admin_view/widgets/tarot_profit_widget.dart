import 'package:flutter/material.dart';

import '../../../../common/widgets/custom_arc_painter.dart';
import '../../../../resources/constants/colors.dart';
import 'tarot_students_and_readers_widgets.dart';

class TarotProfitWidget extends StatelessWidget {
  final int students;
  const TarotProfitWidget({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);

    return Container(
      height: media.height * 0.5,
      decoration: BoxDecoration(
        color: TarotColors.containerColor.withOpacity(0.5),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // HOME IMAGE BACKGROUND
          Image.asset('assets/images/home_bg.png'),

          // ARCH STACK
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                padding: EdgeInsets.only(bottom: media.width * 0.05),
                width: media.width * 0.7,
                height: media.height * 0.7,
                child: CustomPaint(
                  painter: CustomArcPainter(end: students * 2),
                ),
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: media.width * 0.05),
              Image.asset(
                'assets/images/app_logo.png',
                width: media.width * 0.25,
                height: 45,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 9),
              Text(
                "\$$students",
                style: const TextStyle(
                    color: TarotColors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(height: media.width * 0.055),
              Text(
                "This month Earnings",
                style: TextStyle(
                    color: TarotColors.grey40,
                    fontSize: 12,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(height: media.width * 0.07),
              InkWell(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: TarotColors.border.withOpacity(0.15)),
                      color: TarotColors.grey60.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12)),
                  child: Text(
                    "See your Profit",
                    style: TextStyle(
                      color: TarotColors.grey30,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            ],
          ),

          // TAROT STUDENTS READERS AND PROFIT WIDGET
          TarotStudentsReadersAndProfitWidget(students: students)
        ],
      ),
    );
  }
}
