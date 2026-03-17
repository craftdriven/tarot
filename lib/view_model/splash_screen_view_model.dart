// ignore_for_file: use_build_context_synchronously

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../resources/service/service_constants.dart';
import '/utils/route/routes_name.dart';

class SplashScreenViewModel extends ChangeNotifier {
  Timer? timer;

  void splashScreenCounter(BuildContext context) async {
    if (user != null) {
      final checkUser = await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .get();
      bool isBlocked = checkUser.data()?['isBlocked'] ?? false;

      if (isBlocked) {
        Navigator.pushReplacementNamed(context, RouteName.userBlockView);
      } else {
        timer = Timer(const Duration(seconds: 2), () {
          Navigator.pushReplacementNamed(context, RouteName.checkIfUserExist);
        });
      }
    } else {
      timer = Timer(const Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, RouteName.login);
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}
