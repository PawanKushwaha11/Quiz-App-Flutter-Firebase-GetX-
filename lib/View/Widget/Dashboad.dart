import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:flutter_test2/View/Question_Screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class Dashboad extends StatelessWidget {
  const Dashboad({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    QuestionControlle questionControlle = Get.put(QuestionControlle());
    var storage = GetStorage();
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 3,
          centerTitle: true,
          title: Text(
            "Dashboard",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        body: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection("catagris").snapshots(),
            builder: (
              context,
              AsyncSnapshot snapshot,
            ) {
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
              return GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: snapshot.data!.docs.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (context, index) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.all(10),
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            onTap: () {
                              questionControlle.getdata.value =
                                  snapshot.data.docs[index]['catdata'];
                              storage.write("catdata", questionControlle.getdata.value);
                              Get.to(
                                QuestionScreen(),
                              );
                            },
                            child: CachedNetworkImage(
                              imageUrl: snapshot.data!.docs[index]['catimg'],
                              width: Get.width * .3,
                              height: Get.height * .1,
                              fit: BoxFit.cover,
                              placeholder: (context, url) {
                                return Center(
                                  child: CircularProgressIndicator(),
                                );
                              },
                            ),
                          )),
                    );
                  });
            }),
      ),
    );
  }
}
