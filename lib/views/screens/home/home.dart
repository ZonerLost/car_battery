// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:fire_fighter/views/screens/home/locate_battery.dart';
import 'package:fire_fighter/views/screens/notifications/notifications.dart';
import 'package:fire_fighter/views/widget/my_button_new.dart';
import 'package:fire_fighter/views/widget/my_text_widget.dart';
import 'package:fire_fighter/views/widget/my_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:fire_fighter/constants/app_colors.dart';
import 'package:fire_fighter/generated/assets.dart';
import 'package:fire_fighter/views/widget/common_image_view_widget.dart';
import 'package:fire_fighter/views/widget/custom_animated_column.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List of car models for the dropdown
  final List<String> carModels = [
    'Civic',
    'Accord',
    'Camry',
    'Corolla',
    'Mustang',
    'F-150',
  ];

  // Variable to store the selected model
  String selectedModel = "Select Car Model"; // Initialize with hint text

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedListView(
        padding: EdgeInsets.all(32),
        children: [
          Gap(50),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Bounce(
                onTap: () {
                  Get.to(() => NotificationScreen());
                },
                child: CommonImageView(
                  imagePath: Assets.imagesBellRing,
                  height: 24,
                ),
              ),
            ],
          ),
          Gap(16),
          Row(
            children: [
              MyText(
                text: "Welcome Kashan",
                size: 24,
                color: kFontText,
                weight: FontWeight.w700,
              ),
            ],
          ),
          MyText(
            text:
                "Locate the car battery easily by just entering make, model and year.",
            size: 20,
            paddingBottom: 32,
            color: kFontText7,
            weight: FontWeight.w600,
          ),
          Gap(30),
          Row(
            children: [
              MyText(
                text: "Make ",
                size: 20,
                paddingBottom: 12,
                color: kFontText,
                weight: FontWeight.w600,
              ),
              MyText(
                text: "* ",
                size: 20,
                paddingBottom: 12,
                color: kPrimaryColor,
                weight: FontWeight.w600,
              ),
            ],
          ),
          MyTextField(
            hint: "Select Car Make ",
            hintsize: 14,
            hintColor: kFontText5,
            hintWeight: FontWeight.w600,
            marginBottom: 12,
            prefix: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonImageView(
                imagePath: Assets.imagesCarTaxiFront,
                height: 24,
              ),
            ),
            borderColor: kBorderColor3,
          ),
          Row(
            children: [
              MyText(
                text: "Model ",
                size: 20,
                paddingBottom: 12,
                color: kFontText,
                weight: FontWeight.w600,
              ),
              MyText(
                text: "* ",
                size: 20,
                paddingBottom: 12,
                color: kPrimaryColor,
                weight: FontWeight.w600,
              ),
            ],
          ),
          // CustomDropDown(
          //   hint: "Select Car Model",
          //   items: carModels,
          //   selectedValue: selectedModel,
          //   onChanged: (newValue) {
          //     setState(() {
          //       selectedModel = newValue;
          //     });
          //   },
          //   labelText: null,
          //   bgColor: kWhite,
          //   marginBottom: 12,
          //   width: double.infinity,
          //   prefixIcon: CommonImageView(
          //     imagePath: Assets.imagesCar,
          //     height: 24,
          //   ),
          // ),
          MyTextField(
            hint: "Select Car Model",
            hintsize: 14,
            hintColor: kFontText5,
            hintWeight: FontWeight.w600,
            marginBottom: 12,
            prefix: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonImageView(
                imagePath: Assets.imagesCarTaxiFront,
                height: 24,
              ),
            ),
            borderColor: kBorderColor3,
          ),
          Row(
            children: [
              MyText(
                text: "Year ",
                size: 20,
                paddingBottom: 12,
                color: kFontText,
                weight: FontWeight.w600,
              ),
            ],
          ),
          MyTextField(
            hint: "Select Year ",
            hintsize: 14,
            hintColor: kFontText5,
            hintWeight: FontWeight.w600,
            marginBottom: 60,
            prefix: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CommonImageView(
                imagePath: Assets.imagesCarTaxiFront,
                height: 24,
              ),
            ),
            borderColor: kBorderColor3,
          ),
          MyButton(
            onTap: () {
              Get.to(() => LocateBatteryScreen());
            },
            radius: 12,
            buttonText: "Locate Battery",
            hasgrad: true,
          ),
        ],
      ),
    );
  }
}
