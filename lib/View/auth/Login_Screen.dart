
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Login_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    LoginController loginController = Get.put(LoginController());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: Get.height * .1,
            ),
            Center(
              child: Image.asset(
                "assets/images/img.png",
                height: Get.height * .310,
                width: Get.width * .5,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              height: Get.height * .2,
            ),
            InkWell(
              onTap: () {
                loginController.signInWithGoogle();
              },
              child: Container(
                height: Get.height * .09,
                width: Get.width * .8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: Get.width * .02,
                    ),
                    Container(
                      width: Get.width * .2,
                      height: Get.height * .08,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: Colors.white,
                      ),
                      child: Image.asset("assets/images/google.png"),
                    ),
                    SizedBox(
                      width: Get.width * .04,
                    ),
                    Text(
                      "Sign In With Google",
                      style: GoogleFonts.inter(
                          color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
