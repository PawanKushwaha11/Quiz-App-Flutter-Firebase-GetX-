import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:flutter_test2/View/Question_Screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    QuestionControlle questionControlle = Get.put(QuestionControlle());
    var storage = GetStorage();
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        Get.back();
        Get.back();

        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 3,
          centerTitle: true,
          title: Text(
            "Quizes",
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('catagris').snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.data == null) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  CarouselSlider.builder(
                      carouselController: CarouselSliderController(),
                      itemCount: 3,
                      itemBuilder: (context, index, idx) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: snapshot.data!.docs[index]['catimg'],
                            width: Get.width * .9,
                            height: Get.height * .2,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                        );
                      },
                      options: CarouselOptions(
                        autoPlay: true,
                        enlargeCenterPage: true,
                      )),
                  SizedBox(
                    height: Get.height * .04,
                  ),
                  Container(
                    height: Get.height * .1,
                    width: Get.width,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(left: 30),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: InkWell(
                                  onTap: () {
                                    storage.remove("current");
                                    storage.remove("wrong");
                                    questionControlle.getdata.value =
                                        snapshot.data.docs[index]['catdata'];
                                    storage.write("catdata", questionControlle.getdata.value);
                                    Get.to(
                                      QuestionScreen(),
                                    );
                                  },
                                  child: CachedNetworkImage(
                                    imageUrl: snapshot.data.docs[index]['catimg'],
                                    width: Get.width * .2250,
                                    height: Get.height * .08,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) {
                                      return Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    },
                                  ),
                                )),
                          );
                        }),
                  ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  Container(
                      height: Get.height * .5,
                      width: Get.width,
                      child: GridView.builder(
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
                                      storage.remove("current");
                                      storage.remove("wrong");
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
                          })),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
