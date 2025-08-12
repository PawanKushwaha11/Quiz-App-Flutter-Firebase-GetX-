import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:flutter_test2/View/Widget/Bottom_Nevigation.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    QuestionControlle questionControlle = Get.put(QuestionControlle());
    var storage = GetStorage();
    var catdata = storage.read("catdata");

    return Scaffold(
      appBar: AppBar(
        elevation: 3,
        centerTitle: true,
        title: Text(
          "Preview",
          style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 19),
        ),
        leading: Row(
          children: [
            SizedBox(
              width: Get.width * .02,
            ),
            IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                )),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection(catdata.toString()).snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            if (snapshot.data == null) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return Column(
              children: [
                SizedBox(
                  height: Get.height * .06,
                ),
                Expanded(
                  child: ListView.builder(
                      itemCount: 4,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            InkWell(

                              child: ListTile(
                                leading: Text(
                                  ".${index + 1}",
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                title: Text(
                                  overflow: TextOverflow.ellipsis,
                                  snapshot.data.docs[index]['ques'],
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: snapshot.data.docs[index]['c'] == true
                                          ? Colors.green
                                          : Colors.red),
                                ),
                                subtitle: Text(snapshot.data.docs[index]['current'],
                                    style: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    )),
                              ),
                            ),
                          ],
                        );
                      }),
                ),
              ],
            );
          }),
    );
  }
}
