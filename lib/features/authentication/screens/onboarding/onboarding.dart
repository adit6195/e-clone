import 'package:e_clone/features/authentication/screens/login/login.dart';
import 'package:e_clone/features/authentication/screens/signup/signup.dart';
import 'package:e_clone/navigation.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/constants/text_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OboardingScreen extends StatelessWidget {
  const OboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final String imagepath = dark? EImages.darkAppLogo : EImages.lightAppLogo;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: EHelperFunctions.screenHeight()*0.18,left: EHelperFunctions.screenWidth()*0.05,right: EHelperFunctions.screenWidth()*0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header(imagepath: imagepath),
              SizedBox(
                height: EHelperFunctions.screenHeight()*0.015,
              ),
              const subtitles(),
            SizedBox(
                height: EHelperFunctions.screenHeight()*0.05,
              ),
              login_options(dark: dark)
            ],
          ),
        ),
      ),
    );
  }
}

class login_options extends StatelessWidget {
  const login_options({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Get.to(() => const LoginScreen());
          },
          child: Container(decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            border: Border.all(color: dark? Colors.white : Colors.black),
            gradient: EColors.buttonGradient,
          ),
          height: EHelperFunctions.screenHeight()*0.05,
          width: EHelperFunctions.screenWidth()*0.9,
           child: const Center(child: Text(ETexts.onLoginButton,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,color: Colors.black)))),
        ),
         SizedBox(
          height: EHelperFunctions.screenHeight()*0.015,
        ),
         GestureDetector(
          onTap: () {
            Get.to(()=>const SignupScreen());
          },
           child: Container(decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            border: Border.all(color: dark? Colors.white : Colors.black),
            gradient: EColors.greybuttonGradient,
                   ),
                   height: EHelperFunctions.screenHeight()*0.05,
                   width: EHelperFunctions.screenWidth()*0.9,
           child: const Center(child: Text(ETexts.onSignupButton,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,color: Colors.black)))),
         ),
         SizedBox(
          height: EHelperFunctions.screenHeight()*0.015,
        ),
         GestureDetector(
          onTap: () {
            Get.to(()=>const NavigationMenu());
          },
           child: Container(decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(5)),
            border: Border.all(color: dark? Colors.white : Colors.black),
            gradient: EColors.greybuttonGradient,
            
                   ),
                   height: EHelperFunctions.screenHeight()*0.05,
                   width: EHelperFunctions.screenWidth()*0.9,
           child: const Center(child: Text(ETexts.onSkipButton,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black)))),
         ),
      ],
    );
  }
}

class subtitles extends StatelessWidget {
  const subtitles({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(ETexts.onBoardingSubTitle1,style: Theme.of(context).textTheme.titleSmall,),
        SizedBox(
          height: EHelperFunctions.screenHeight()*0.015,
        ),
        Text(ETexts.onBoardingSubTitle2,style: Theme.of(context).textTheme.titleSmall,),
        SizedBox(
          height: EHelperFunctions.screenHeight()*0.015,
        ),
        Text(ETexts.onBoardingSubTitle3,style: Theme.of(context).textTheme.titleSmall,),
      ],
    );
  }
}

class header extends StatelessWidget {
  const header({
    super.key,
    required this.imagepath,
  });

  final String imagepath;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: SizedBox(
            height: EHelperFunctions.screenHeight()*0.08,
            width: EHelperFunctions.screenWidth()*0.7,
            child: Image(image: AssetImage(imagepath))),
        ),
        SizedBox(
          height: EHelperFunctions.screenHeight()*0.04,
        ),
        Center(
          child: Text(ETexts.onBoardingTitle1, style: Theme.of(context).textTheme.headlineMedium,),
        ),
      ],
    );
  }
}