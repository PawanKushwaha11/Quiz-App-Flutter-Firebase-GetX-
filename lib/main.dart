import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test2/View/Home_page.dart';
import 'package:flutter_test2/View/Question_Screen.dart';
import 'package:flutter_test2/View/Widget/Bottom_Nevigation.dart';

import 'package:get/get_navigation/get_navigation.dart';
import 'package:get_storage/get_storage.dart';

import 'View/auth/Shaplash_Screen.dart';
import 'firebase_options.dart';

void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Quiz App',
      theme: ThemeData(),
      debugShowCheckedModeBanner: false,
      home: ShaplashScreen(),
    );
  }
}
