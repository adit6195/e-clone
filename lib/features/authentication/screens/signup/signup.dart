import 'package:e_clone/features/authentication/screens/login/login.dart';
import 'package:e_clone/navigation.dart';
import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/constants/sizes.dart';
import 'package:e_clone/utils/constants/text_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final String imagepath = dark ? EImages.darkAppLogo : EImages.lightAppLogo;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: EHelperFunctions.screenHeight() * 0.11,
              width: EHelperFunctions.screenWidth(),
              color: dark ? EColors.black : Colors.grey[400],
              child: Align(
                alignment: Alignment.center,
                child: SafeArea(
                  child: SizedBox(
                    width: EHelperFunctions.screenWidth() * 0.5,
                    height: EHelperFunctions.screenHeight() * 0.05,
                    child: Image(
                      image: AssetImage(imagepath),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: EHelperFunctions.screenHeight() * 0.01,
            ),
            signupForm(dark: dark),
            signupFooter(dark: dark),
          ],
        ),
      ),
    );
  }
}

class signupFooter extends StatelessWidget {
  const signupFooter({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Center(
          child: Column(
            children: [
              SizedBox(
                height: EHelperFunctions.screenHeight()*0.06,
                child: Divider(
                  thickness: 3,
                  color: dark?EColors.black:Colors.grey[400]
                ),
              ),
        Container(decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(5)),
          border: Border.all(color: dark? Colors.white : Colors.black),
          gradient: EColors.greybuttonGradient,
        ),
        height: EHelperFunctions.screenHeight()*0.05,
        width: EHelperFunctions.screenWidth()*0.9,
         child: ElevatedButton(onPressed: () {
           Get.to(()=> const LoginScreen());
         },
         style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent,shadowColor: Colors.transparent), child: const Text(ETexts.onLoginButton,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,color: Colors.black)),
         ))]));
  }
}

class signupForm extends StatelessWidget {
  const signupForm({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
              height: EHelperFunctions.screenHeight() * 0.73,
              width: EHelperFunctions.screenWidth() * 0.8,
              decoration: BoxDecoration(
        color: dark ? EColors.black : Colors.grey[400],
        border: Border.all(
            color: dark ? Colors.white : Colors.black, width: 0.5),
        borderRadius: const BorderRadius.all(Radius.circular(15))),
              padding: EdgeInsets.symmetric(
        horizontal: EHelperFunctions.screenWidth() * 0.05,
        vertical: EHelperFunctions.screenHeight() * 0.02),
              child: SingleChildScrollView(
                child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ETexts.createAccount,
                            style: Theme.of(context).textTheme.headlineLarge),
                        SizedBox(
                          height: EHelperFunctions.screenHeight() * 0.02,
                        ),
                        Form(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(ETexts.name,
                  style: Theme.of(context).textTheme.titleSmall),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.01,
                            ),
                            TextFormField(
                style: Theme.of(context).textTheme.bodyMedium,
                decoration: InputDecoration(
                  prefix: Padding(
                    padding: EdgeInsets.only(
                        right: EHelperFunctions.screenWidth() * 0.02),
                    child: Icon(Iconsax.personalcard,
                        color: dark ? EColors.grey : Colors.grey[800]),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.grey[800] : Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color:
                            dark ? EColors.darkGrey : Colors.grey.shade800),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color: dark ? EColors.white : Colors.grey.shade800),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 1, color: EColors.error),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 2, color: EColors.error),
                  ),
                ),
                            ),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.03,
                            ),
                            Text(ETexts.email,
                  style: Theme.of(context).textTheme.titleSmall),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.01,
                            ),
                            TextFormField(
                style: Theme.of(context).textTheme.bodyMedium,
                decoration: InputDecoration(
                  prefix: Padding(
                    padding: EdgeInsets.only(
                        right: EHelperFunctions.screenWidth() * 0.02),
                    child: Icon(Icons.mail,
                        color: dark ? EColors.grey : Colors.grey[800]),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.grey[800] : Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color:
                            dark ? EColors.darkGrey : Colors.grey.shade800),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color: dark ? EColors.white : Colors.grey.shade800),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 1, color: EColors.error),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 2, color: EColors.error),
                  ),
                ),
                            ),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.03,
                            ),
                            Text(ETexts.password,
                                style: Theme.of(context).textTheme.titleSmall),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.01,
                            ),
                            TextFormField(
                style: Theme.of(context).textTheme.bodyMedium,
                decoration: InputDecoration(
                  prefix: Padding(
                    padding: EdgeInsets.only(
                        right: EHelperFunctions.screenWidth() * 0.02),
                    child: Icon(Iconsax.password_check,
                        color: dark ? EColors.grey : Colors.grey[800]),
                  ),
                  filled: true,
                  fillColor: dark ? Colors.grey[800] : Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color:
                            dark ? EColors.darkGrey : Colors.grey.shade800),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide: BorderSide(
                        width: 1,
                        color: dark ? EColors.white : Colors.grey.shade800),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 1, color: EColors.error),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(ESizes.inputFieldRadius),
                    borderSide:
                        const BorderSide(width: 2, color: EColors.error),
                  ),
                ),
                            ),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.03,
                            ),
                            GestureDetector(
                onTap: () {
                            Get.to(()=>const NavigationMenu());
                          },
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(5)),
                      border: Border.all(
                          color: dark ? Colors.white : Colors.black),
                      gradient: EColors.buttonGradient,

                    ),
                    height: EHelperFunctions.screenHeight() * 0.05,
                    width: EHelperFunctions.screenWidth() * 0.9,
                    child: const Center(
                        child: Text(ETexts.signIn,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Colors.black)))),
                            ),
                            SizedBox(
                height: EHelperFunctions.screenHeight() * 0.03,
                            ),
                            Text(
                ETexts.subTitle,
                style: Theme.of(context).textTheme.titleSmall,
                            )
                          ],
                        )),
                      ],
                ),
              ),
            ),
    );
  }
}
