import 'package:flutter/material.dart';
import 'package:tarrot/views/admin/admin_feedback_view/admin_feedback_and_rating_view.dart';
import 'package:tarrot/views/admin/admin_view/admin_view.dart';
import 'package:tarrot/views/admin/block_admin_view/block_admin_view.dart';
import 'package:tarrot/views/admin/cards/view_cards/admin_tarot_card_view.dart';
import 'package:tarrot/views/admin/users/admin_user_and_reader_view.dart';
import 'package:tarrot/views/block/block_user_view.dart';
import 'package:tarrot/views/bottom_navigation/bottom_navigation_view.dart';
import 'package:tarrot/views/card_screen/card_screen.dart';
import 'package:tarrot/views/cards/cards/cards_info_view.dart';
import 'package:tarrot/views/chat/user_chat_list_view.dart';
import 'package:tarrot/views/feedback_support/feedback_support_view.dart';
import 'package:tarrot/views/purchase/in_app_purchase_view.dart';

import '../../models/cards_model.dart';
import '/models/user_model.dart';
import '/views/admin/cards/add_cards/add_cards_view.dart';
import '/views/auth/login/login_view.dart';
import '/views/auth/otp_phone/otp_phone_view.dart';
import '/views/auth/password_verified/password_verified_view.dart';
import '/views/auth/phone/phone_view.dart';
import '/views/auth/register/register_view.dart';
import '/views/auth/send_reset_password/send_reset_password_view.dart';
import '/views/home/home_view.dart';
import '/views/profile/create_profile/create_profile_view.dart';
import '/views/profile/edit_profile/edit_profile_view.dart';
import '/views/profile/profile/profile_view.dart';
import '/views/splash/splash_view.dart';
import '/views/verify/check_if_user_exist/check_if_user_exist_view.dart';
import 'routes_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // SPLASH VIEW
      case RouteName.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashView(),
        );

      // LOGIN VIEW
      case RouteName.login:
        return MaterialPageRoute(
          builder: (_) => const LoginView(),
        );

      // REGISTER VIEW
      case RouteName.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterView(),
        );

      // PHONE NUMBER AUTHENTICATION VIEW
      case RouteName.phoneView:
        return MaterialPageRoute(
          builder: (_) => const PhoneView(),
        );

      // PHONE NUMBER AUTHENTICATION VIEW
      case RouteName.home:
        return MaterialPageRoute(
          builder: (_) => const HomeView(),
        );

      // CHECK IF USER EXIST
      case RouteName.checkIfUserExist:
        return MaterialPageRoute(
          builder: (_) => const CheckIfUserExistView(),
        );

      // BOTTOM NAVIGATION VIEW
      case RouteName.bottomNavigation:
        return MaterialPageRoute(
          builder: (_) => const BottomNavigationView(),
        );

      // PROFILE VIEW
      case RouteName.profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileView(),
        );

      //EDIT PROFILE VIEW
      case RouteName.editProfile:
        return MaterialPageRoute(
          builder: (_) => EditProfileView(
            user: UserModel.initialUser,
          ),
        );

      //ADD CARDS FOR USER READERS VIEW
      case RouteName.addCardView:
        CardsModel card = CardsModel();
        return MaterialPageRoute(
          builder: (_) => AddCardsView(card: card),
        );

      //ADD CARDS FOR USER READERS VIEW
      case RouteName.cardsView:
        return MaterialPageRoute(
          builder: (_) => const CardView(),
        );

      // CARDS INFO VIEW FOR USER READERS VIEW
      case RouteName.cardsInfoView:
        CardsModel emptyCard = CardsModel.empty();

        return MaterialPageRoute(
          builder: (_) => CardsInfoView(
            cardsModel: emptyCard,
          ),
        );

      // CREATE PROFILE FOR USER
      case RouteName.createProfile:
        return MaterialPageRoute(
          builder: (_) => CreateProfileView(
            user: UserModel.initialUser,
          ),
        );

      // RESET PASSWORD VIEW
      case RouteName.resetPassword:
        return MaterialPageRoute(
          builder: (_) => const SendResetPasswordView(),
        );

      // RESET PASSWORD VERFIED VIEW
      case RouteName.passwordVerified:
        return MaterialPageRoute(
          builder: (_) => const PasswordVerifiedView(),
        );

      // OTP VERIFY VIEW
      case RouteName.otpPhoneView:
        // Extract arguments passed to the route
        final Map<String, dynamic>? args =
            settings.arguments as Map<String, dynamic>?;

        // Access phoneNumber and verificationId from the arguments map
        final String phoneNumber = args?['phoneNumber'] ?? "";
        final String verificationId = args?['verificationId'] ?? "";

        // Pass phoneNumber and verificationId to OtpPhoneView
        return MaterialPageRoute(
          builder: (_) => OtpPhoneView(
            phoneNumber: phoneNumber,
            verificationId: verificationId,
          ),
        );

      //IN APP PURCHASE VIEW FOR USER
      case RouteName.inAppPurchaseView:
        return MaterialPageRoute(
          builder: (_) => const InAppPurchaseView(),
        );

      //BLOCK USER VIEW
      case RouteName.userBlockView:
        return MaterialPageRoute(
          builder: (_) => const BlockUserView(),
        );

      //USER CHAT LIST VIEW
      case RouteName.userChatView:
        return MaterialPageRoute(
          builder: (_) => const UserChatListView(),
        );

      //FEEDBACK AND SURVEY
      case RouteName.feedbackAndSurveyView:
        return MaterialPageRoute(
          builder: (_) => const FeedbackAndSupportView(),
        );

      // ------ > Admin < -------
      //Add Cards For User Readers View
      case RouteName.adminView:
        return MaterialPageRoute(
          builder: (_) => const AdminView(),
        );

      //Admin User And Reader View
      case RouteName.adminUserAndReaderView:
        return MaterialPageRoute(
          builder: (_) => const AdminTarotUserAndReaderView(value: ""),
        );

      //ADMIN FEEDBACK AND SURVEY VIEW
      case RouteName.adminFeedbackAndRatingView:
        return MaterialPageRoute(
          builder: (_) => const AdminFeedbackAndRatingView(),
        );

      //Admin Cards View
      case RouteName.adminCardView:
        return MaterialPageRoute(
          builder: (_) => const AdminTarotCardView(),
        );

      //Block Admin View
      case RouteName.adminBlockView:
        return MaterialPageRoute(
          builder: (_) => const BlockAdminView(),
        );

      default:
        // DEFAULT MESSAGE
        return MaterialPageRoute(
          builder: (_) {
            return const Scaffold(
              body: Center(
                child: Text('No Route Found'),
              ),
            );
          },
        );
    }
  }
}
