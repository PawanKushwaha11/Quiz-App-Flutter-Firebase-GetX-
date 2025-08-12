import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_test2/View/Widget/Bottom_Nevigation.dart';
import 'package:flutter_test2/View/auth/Login_Screen.dart';
import 'package:get/get.dart';

import 'package:google_sign_in/google_sign_in.dart';

class Shaplashcontroller extends GetxController {
  final GoogleSignIn googleSignIn = GoogleSignIn();
  final FirebaseAuth auth = FirebaseAuth.instance;
  GoNextScreen() {
    Get.to(LoginScreen());
  }

  @override
  void onInit() {
    Future.delayed(Duration(seconds: 3), () {
      GoNextScreen();

      if (auth.currentUser == null) {
        Get.offAll(LoginScreen());
      } else {
        Get.offAll(() => BottomNevigation());
      }
    });
    super.onInit();
  }
}
