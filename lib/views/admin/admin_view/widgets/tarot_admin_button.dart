import 'package:flutter/material.dart';
import 'package:tarrot/utils/route/routes_name.dart';
import 'package:tarrot/views/admin/admin_feedback_view/admin_feedback_and_rating_view.dart';
import 'package:tarrot/views/admin/payment_view/user_payment_view.dart';
import 'package:tarrot/views/admin/users/admin_user_and_reader_view.dart';
import 'package:tarrot/views/chat/user_chat_list_view.dart';

import '../../../../common/widgets/subscription_cell.dart';

class TarotAdminButton extends StatelessWidget {
  const TarotAdminButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List subArr = [
      {
        'name': 'Tarot Cards',
        'icon': 'assets/icons/tarot_cards.png',
        'price': '5.99'
      },
      {
        'name': 'Tarot Students',
        'icon': 'assets/images/students.png',
        'price': '18.99'
      },
      {
        'name': 'Tarot Readers',
        'icon': 'assets/images/readers.png',
        'price': '15.00'
      },
      {
        'name': 'Blocked Users',
        'icon': 'assets/images/block.png',
        'price': '29.99'
      },
      {
        'name': 'Users Payments',
        'icon': 'assets/images/credit.png',
        'price': '29.99',
      },
      {
        'name': 'FeedBack & Rating',
        'icon': 'assets/images/feedback.png',
        'price': '29.99',
      },
      {
        'name': 'Settings',
        'icon': 'assets/images/settings.png',
        'price': '29.99',
      },
      {
        'name': 'Communication',
        'icon': 'assets/images/chat.png',
        'price': '29.99',
      },
    ];
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1),
      itemBuilder: (context, index) {
        var sObj = subArr[index] as Map? ?? {};
        return SubscriptionCell(
          sObj: sObj,
          onpressed: () {
            checkWhichButton(sObj["name"], context);
          },
        );
      },
      itemCount: subArr.length,
    );
  }
}

void checkWhichButton(String value, BuildContext context) {
  if (value == "Tarot Cards") {
    Navigator.pushNamed(context, RouteName.adminCardView);
  } else if (value == "Tarot Students") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdminTarotUserAndReaderView(
          value: "Tarot Students",
        ),
      ),
    );
  } else if (value == "Tarot Readers") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdminTarotUserAndReaderView(
          value: "Tarot Readers",
        ),
      ),
    );
  } else if (value == "Blocked Users") {
    Navigator.pushNamed(context, RouteName.adminBlockView);
  } else if (value == "Users Payments") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UserPaymentView(),
      ),
    );
  } else if (value == "Communication") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UserChatListView(),
      ),
    );
  } else if (value == "FeedBack & Rating") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdminFeedbackAndRatingView(),
      ),
    );
  }
}
