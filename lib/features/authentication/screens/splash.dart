import 'dart:async';

import 'package:e_clone/features/authentication/screens/onboarding/onboarding.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 3),(){
      Get.to(()=>const OboardingScreen());
      //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> OboardingScreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final String imagepath = dark? EImages.darkAppLogo : EImages.lightAppLogo;
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: EHelperFunctions.screenHeight(),
          width: EHelperFunctions.screenWidth()*0.8,
          child: Image(image:  AssetImage(imagepath),),
        ),
      ),
    );
  }
}