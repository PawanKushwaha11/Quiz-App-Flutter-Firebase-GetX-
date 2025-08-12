import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/View/Widget/Bottom_Nevigation.dart';
import 'package:flutter_test2/View/Widget/Preview_Screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var storage = GetStorage();
    var currnt = storage.read("current");
    var wrong = storage.read("wrong");
    int total = 4;
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(BottomNevigation());
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 3,
          centerTitle: true,
          title: Text(
            "Result",
            style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 19),
          ),
          leading: Row(
            children: [
              SizedBox(
                width: Get.width * .02,
              ),
              IconButton(
                  onPressed: () {
                    Get.offAll(BottomNevigation());
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                  )),
            ],
          ),
        ),
        body: Column(
          children: [
            SizedBox(
              height: Get.height * .2,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: Get.height * .180,
                  width: Get.width * .4,
                  color: Colors.green,
                  child: Column(
                    children: [
                      SizedBox(
                        height: Get.height * .04,
                      ),
                      Center(
                        child: Text(
                          "Current",
                          style: GoogleFonts.inter(
                              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: Get.height * .01,
                      ),
                      Center(
                        child: Text(
                          currnt == null ? "# 0" : "# ${currnt.toString()}",
                          style: GoogleFonts.inter(
                              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: Get.width * .06,
                ),
                Container(
                  height: Get.height * .180,
                  width: Get.width * .4,
                  color: Colors.red,
                  child: Column(
                    children: [
                      SizedBox(
                        height: Get.height * .04,
                      ),
                      Center(
                        child: Text(
                          "Wrong",
                          style: GoogleFonts.inter(
                              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: Get.height * .01,
                      ),
                      Center(
                        child: Text(
                          wrong == null ? "# 0" : "# ${wrong.toString()}",
                          style: GoogleFonts.inter(
                              fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: Get.height * .05,
            ),
            Center(
              child: Container(
                height: Get.height * .180,
                width: Get.width * .4,
                color: Colors.blue,
                child: Column(
                  children: [
                    SizedBox(
                      height: Get.height * .04,
                    ),
                    Center(
                      child: Text(
                        "Total",
                        style: GoogleFonts.inter(
                            fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(
                      height: Get.height * .01,
                    ),
                    Center(
                      child: Text(
                        "# ${total.toString()}",
                        style: GoogleFonts.inter(
                            fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: Get.height * .140,
            ),
            Row(
              children: [
                SizedBox(
                  width: Get.width * .5,
                ),
                InkWell(
                  onTap: () {
                    Get.to(PreviewScreen());
                  },
                  child: Container(
                    height: Get.height * .07,
                    width: Get.width * .320,
                    decoration: BoxDecoration(color: Colors.orange),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Preview",
                          style:
                              GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          width: Get.width * .01,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
