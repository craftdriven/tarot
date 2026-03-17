import 'package:flutter/material.dart';

import '../../../../common/widgets/status_button.dart';
import '../../../../resources/constants/colors.dart';

class TarotStudentsReadersAndProfitWidget extends StatelessWidget {
  final int students;
  const TarotStudentsReadersAndProfitWidget({
    super.key,
    required this.students,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // SPACER
          const Spacer(),
          Row(
            children: [
              // STUDENTS BUTTON
              Expanded(
                child: StatusButton(
                  title: "Students",
                  value: '$students',
                  statuscolor: TarotColors.adminSecondary,
                  onpressed: () {},
                ),
              ),

              // SIZEDBOX
              const SizedBox(width: 8),

              // READERS BUTTON
              Expanded(
                child: StatusButton(
                  title: "Readers",
                  value: '$students',
                  statuscolor: TarotColors.primary10,
                  onpressed: () {},
                ),
              ),

              // SIZEDBOX
              const SizedBox(width: 8),

              // PROFIT BUTTON
              Expanded(
                child: StatusButton(
                  title: "Profit",
                  value: '\$5.99',
                  statuscolor: TarotColors.secondaryg,
                  onpressed: () {},
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
