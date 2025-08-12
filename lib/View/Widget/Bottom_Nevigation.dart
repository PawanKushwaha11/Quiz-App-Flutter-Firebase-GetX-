import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/Controller/Question_controller.dart';
import 'package:flutter_test2/View/Home_page.dart';
import 'package:flutter_test2/View/Widget/Account_screen.dart';
import 'package:flutter_test2/View/Widget/Dashboad.dart';
import 'package:get/get.dart';

class BottomNevigation extends StatefulWidget {
  const BottomNevigation({Key? key}) : super(key: key);

  @override
  State<BottomNevigation> createState() => _BottomNevigationState();
}

class _BottomNevigationState extends State<BottomNevigation> {
  @override
  Widget build(BuildContext context) {
    QuestionControlle questionControlle = Get.put(QuestionControlle());
    List Screen = [
      HomePage(),
      Dashboad(),
      AccountScreen(),
    ];
    return WillPopScope(
      onWillPop: () async {
        Get.back();
        Get.back();
        Get.back();

        return true;
      },
      child: Scaffold(
        bottomNavigationBar: CurvedNavigationBar(
          items: [
            Icon(Icons.home),
            Icon(Icons.dashboard),
            Icon(Icons.account_box),
          ],
          index: questionControlle.bottomindex.value,
          onTap: (val) {
            setState(() {
              questionControlle.bottomindex.value = val;
            });
          },
        ),
        body: Screen[questionControlle.bottomindex.value],
      ),
    );
  }
}
