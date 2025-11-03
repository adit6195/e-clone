import 'package:e_clone/utils/constants/colors.dart';
import 'package:e_clone/utils/constants/image_strings.dart';
import 'package:e_clone/utils/constants/sizes.dart';
import 'package:e_clone/utils/constants/text_strings.dart';
import 'package:e_clone/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPassScreen extends StatelessWidget {
  const ForgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EHelperFunctions.isDarkMode(context);
    final String imagepath = dark ? EImages.darkAppLogo : EImages.lightAppLogo;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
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
              Positioned(
                top: EHelperFunctions.screenHeight()*0.042,
                left: EHelperFunctions.screenWidth()*0.02,
                child: IconButton(
                onPressed: () {
                  
                },
                icon: Icon(Iconsax.direct_left5,size: 30, color: dark ? EColors.grey : Colors.grey[800],)))
          ]),
            SizedBox(
              height: EHelperFunctions.screenHeight() * 0.05,
            ),
            forgetForm(dark: dark),
          ],
        ),
      ),
    );
  }
}

class forgetForm extends StatelessWidget {
  const forgetForm({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Center(
          child: Container(
      height: EHelperFunctions.screenHeight() * 0.45,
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
                Text(ETexts.forgetPassword,
                    style: Theme.of(context).textTheme.headlineLarge),
                SizedBox(
                  height: EHelperFunctions.screenHeight() * 0.02,
                ),
                Form(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ETexts.forgetPasswordSubTitle,
          style: Theme.of(context).textTheme.titleSmall),
                    SizedBox(
        height: EHelperFunctions.screenHeight() * 0.03,
                    ),
                    TextFormField(
                      
        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(
          labelText: "Email",
          labelStyle: Theme.of(context).textTheme.bodySmall,
          prefix: Padding(
            padding: EdgeInsets.only(
                right: EHelperFunctions.screenWidth() * 0.02),
            child: Icon(Icons.mail,
                color:
                    dark ? EColors.grey : Colors.grey[800]),
          ),
          filled: true,
          fillColor: dark ? Colors.grey[800] : Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
                ESizes.inputFieldRadius),
            borderSide: BorderSide(
                width: 1,
                color: dark
                    ? EColors.darkGrey
                    : Colors.grey.shade800),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
                ESizes.inputFieldRadius),
            borderSide: BorderSide(
                width: 1,
                color: dark
                    ? EColors.white
                    : Colors.grey.shade800),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
                ESizes.inputFieldRadius),
            borderSide: const BorderSide(
                width: 1, color: EColors.error),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(
                ESizes.inputFieldRadius),
            borderSide: const BorderSide(
                width: 2, color: EColors.error),
          ),
        ),
                    ),
                    SizedBox(
        height: EHelperFunctions.screenHeight() * 0.05,
                    ),
                    GestureDetector(
                  onTap: () {
                  },
                  child: Container(decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  border: Border.all(color: dark? Colors.white : Colors.black),
                  gradient: EColors.buttonGradient,
                  ),
                  height: EHelperFunctions.screenHeight()*0.05,
                  width: EHelperFunctions.screenWidth()*0.9,
                   child: const Center(child: Text(ETexts.submit,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400,color: Colors.black)))),
                ),
                  ],
                )),
              ],
        ),
      ),
    ),
          
        );
  }
}