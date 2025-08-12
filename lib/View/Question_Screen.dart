import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:flutter_test2/View/Home_page.dart';
import 'package:flutter_test2/View/Widget/Bottom_Nevigation.dart';
import 'package:flutter_test2/View/Widget/Result_Screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {
  QuestionScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  var color = Colors.white;

  @override
  Widget build(BuildContext context) {
    var storage = GetStorage();
    QuestionControlle questionControlle = Get.put(QuestionControlle());
    return Scaffold(
      appBar: AppBar(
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
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream:
              FirebaseFirestore.instance.collection(questionControlle.getdata.value).snapshots(),
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            return Obx(() {
              return Column(
                children: [
                  SizedBox(
                    height: Get.height * .02,
                  ),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        imageUrl: snapshot.data!.docs[questionControlle.isindx.value]['img'],
                        width: Get.width * .8,
                        fit: BoxFit.cover,
                        height: Get.height * .2,
                        placeholder: (context, index) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  Text(
                    snapshot.data!.docs[questionControlle.isindx.value]['ques'],
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 19),
                  ),
                  SizedBox(
                    height: Get.height * .02,
                  ),
                  questionControlle.isgemed.value == true
                      ? Container(
                          width: Get.width * .7,
                          height: Get.height * .07,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: snapshot.data!.docs[questionControlle.isindx.value]
                                              ['o1'] ==
                                          snapshot.data!.docs[questionControlle.isindx.value]
                                              ['current']
                                      ? Colors.green
                                      : Colors.red)),
                          child: Center(
                            child: Text(snapshot.data.docs[questionControlle.isindx.value]['o1']),
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            setState(() {
                              questionControlle.bro.value = true;
                              questionControlle.isgemed.value = true;
                              if (snapshot.data!.docs[questionControlle.isindx.value]['o1'] ==
                                  snapshot.data!.docs[questionControlle.isindx.value]['current']) {
                                questionControlle.bb.value++;
                                storage.write("current", questionControlle.bb.value);
                                print({"questionControlle.bb.value${questionControlle.bb.value}"});
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": true,
                                });
                              } else {
                                questionControlle.tv.value++;

                                storage.write("wrong", questionControlle.tv.value);
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": false,
                                });
                              }
                            });
                          },
                          child: Container(
                            width: Get.width * .7,
                            height: Get.height * .07,
                            decoration:
                                BoxDecoration(border: Border.all(width: 1, color: Colors.black)),
                            child: Center(
                              child: Text(snapshot.data.docs[questionControlle.isindx.value]['o1']),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  questionControlle.isgemed.value == true
                      ? Container(
                          width: Get.width * .7,
                          height: Get.height * .07,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: snapshot.data!.docs[questionControlle.isindx.value]
                                              ['o2'] ==
                                          snapshot.data!.docs[questionControlle.isindx.value]
                                              ['current']
                                      ? Colors.green
                                      : Colors.red)),
                          child: Center(
                            child: Text(snapshot.data.docs[questionControlle.isindx.value]['o2']),
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            setState(() {
                              questionControlle.bro.value = true;
                              questionControlle.isgemed.value = true;
                              if (snapshot.data!.docs[questionControlle.isindx.value]['o2'] ==
                                  snapshot.data!.docs[questionControlle.isindx.value]['current']) {
                                questionControlle.bb.value++;

                                storage.write("current", questionControlle.bb.value);
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": true,
                                });
                              } else {
                                questionControlle.tv.value++;

                                storage.write("wrong", questionControlle.tv.value);
                                questionControlle.tv.value++;
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": false,
                                });
                                storage.write("wrong", questionControlle.tv.value);
                              }
                            });
                          },
                          child: Container(
                            width: Get.width * .7,
                            height: Get.height * .07,
                            decoration:
                                BoxDecoration(border: Border.all(width: 1, color: Colors.black)),
                            child: Center(
                              child: Text(snapshot.data.docs[questionControlle.isindx.value]['o2']),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  questionControlle.isgemed.value == true
                      ? Container(
                          width: Get.width * .7,
                          height: Get.height * .07,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: snapshot.data!.docs[questionControlle.isindx.value]
                                              ['o3'] ==
                                          snapshot.data!.docs[questionControlle.isindx.value]
                                              ['current']
                                      ? Colors.green
                                      : Colors.red)),
                          child: Center(
                            child: Text(snapshot.data.docs[questionControlle.isindx.value]['o3']),
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            setState(() {
                              questionControlle.bro.value = true;
                              questionControlle.isgemed.value = true;
                              if (snapshot.data!.docs[questionControlle.isindx.value]['o3'] ==
                                  snapshot.data!.docs[questionControlle.isindx.value]['current']) {
                                questionControlle.bb.value++;
                                storage.write("current", questionControlle.bb.value);
                                storage.write("wrong", questionControlle.tv.value);
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": true,
                                });
                              } else {
                                questionControlle.tv.value++;
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": false,
                                });
                                storage.write("wrong", questionControlle.tv.value);
                              }
                            });
                          },
                          child: Container(
                            width: Get.width * .7,
                            height: Get.height * .07,
                            decoration:
                                BoxDecoration(border: Border.all(width: 1, color: Colors.black)),
                            child: Center(
                              child: Text(snapshot.data.docs[questionControlle.isindx.value]['o3']),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  questionControlle.isgemed.value == true
                      ? Container(
                          width: Get.width * .7,
                          height: Get.height * .07,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: snapshot.data!.docs[questionControlle.isindx.value]
                                              ['o4'] ==
                                          snapshot.data!.docs[questionControlle.isindx.value]
                                              ['current']
                                      ? Colors.green
                                      : Colors.red)),
                          child: Center(
                            child: Text(snapshot.data.docs[questionControlle.isindx.value]['o4']),
                          ),
                        )
                      : InkWell(
                          onTap: () {
                            setState(() {
                              questionControlle.bro.value = true;
                              questionControlle.isgemed.value = true;
                              if (snapshot.data!.docs[questionControlle.isindx.value]['o4'] ==
                                  snapshot.data!.docs[questionControlle.isindx.value]['current']) {
                                questionControlle.bb.value++;
                                storage.write("current", questionControlle.bb.value);
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": true,
                                });
                              } else {
                                questionControlle.tv.value++;

                                storage.write("wrong", questionControlle.tv.value);
                                FirebaseFirestore.instance
                                    .collection(questionControlle.getdata.value)
                                    .doc(snapshot.data.docs[questionControlle.isindx.value].id)
                                    .update({
                                  "c": false,
                                });
                                storage.write("wrong", questionControlle.tv.value);
                              }
                            });
                          },
                          child: Container(
                            width: Get.width * .7,
                            height: Get.height * .07,
                            decoration:
                                BoxDecoration(border: Border.all(width: 1, color: Colors.black)),
                            child: Center(
                              child: Text(snapshot.data.docs[questionControlle.isindx.value]['o4']),
                            ),
                          ),
                        ),
                  SizedBox(
                    height: Get.height * .03,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: Get.width * .550,
                      ),
                      questionControlle.isfinisd == true
                          ? StreamBuilder(
                              stream: FirebaseFirestore.instance.collection('user').snapshots(),
                              builder: (context, AsyncSnapshot snapshot) {
                                return InkWell(
                                  onTap: () {
                                    Get.offAll(ResultScreen());
                                    FirebaseFirestore.instance
                                        .collection('user')
                                        .doc(snapshot.data.docs[0].id)
                                        .update({"label": snapshot.data.docs[0]['label'] + 1});
                                  },
                                  child: Container(
                                    height: Get.height * .07,
                                    width: Get.width * .3,
                                    decoration: BoxDecoration(color: Colors.black),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          questionControlle.isfinisd == true ? "Finish" : "Next",
                                          style: GoogleFonts.inter(
                                              color: Colors.white, fontWeight: FontWeight.bold),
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
                                );
                              })
                          : InkWell(
                              onTap: () {
                                questionControlle.nextquiz();
                              },
                              child: Container(
                                height: Get.height * .07,
                                width: Get.width * .3,
                                decoration: BoxDecoration(color: Colors.black),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Next",
                                      style: GoogleFonts.inter(
                                          color: Colors.white, fontWeight: FontWeight.bold),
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
                  )
                ],
              );
            });
          },
        ),
      ),
    );
  }
}
