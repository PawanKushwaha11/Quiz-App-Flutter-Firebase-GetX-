import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({Key? key}) : super(key: key);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection("user").snapshots(),
              builder: (context, AsyncSnapshot snapshot) {
                if (snapshot.data == null) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return Column(
                  children: [
                    SizedBox(
                      height: Get.height * .05,
                    ),
                    Row(
                      children: [
                        Container(
                          width: Get.width * .3,
                          height: 2,
                          color: Colors.grey.shade400,
                        ),
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(200),
                            child: Image.asset(
                              "assets/images/img_1.png",
                              width: 140,
                              fit: BoxFit.cover,
                              height: 140,
                            ),
                          ),
                        ),
                        Container(
                          width: Get.width * .305,
                          height: 2,
                          color: Colors.grey.shade400,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: Get.height * .04,
                    ),
                    Text(
                      "Label",
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      height: Get.height * .01,
                    ),
                    Text(
                      "# ${snapshot.data.docs[0]['label'].toString()}",
                      style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    SizedBox(
                      height: Get.height * .07,
                    ),
                    Container(
                      width: Get.width,
                      height: 2,
                      color: Colors.grey.shade400,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
