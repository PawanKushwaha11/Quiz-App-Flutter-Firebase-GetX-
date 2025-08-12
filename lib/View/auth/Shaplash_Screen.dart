import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Shaplash_Controller.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class ShaplashScreen extends StatelessWidget {
  const ShaplashScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
     Shaplashcontroller shaplashcontroller = Get.put(Shaplashcontroller());
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/images/img.png",
                height: Get.height * .3,
                width: Get.width * .5,
                fit: BoxFit.cover,
              ),
            ),
            Center(
                child: Text(
              "Quiz App",
              style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold),
            )),
          ],
        ),
      ),
    );
  }
}
