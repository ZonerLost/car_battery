// ignore_for_file: prefer_const_constructors

import 'package:bounce/bounce.dart';
import 'package:fire_fighter/constants/app_colors.dart';
import 'package:fire_fighter/generated/assets.dart';
import 'package:fire_fighter/views/screens/dialogs/dialogs.dart';
import 'package:fire_fighter/views/widget/common_image_view_widget.dart';
import 'package:fire_fighter/views/widget/custom_animated_column.dart';
import 'package:fire_fighter/views/widget/my_button_new.dart';
import 'package:fire_fighter/views/widget/my_text_widget.dart';
import 'package:fire_fighter/views/widget/my_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class WrongLocationScreen extends StatefulWidget {
  const WrongLocationScreen({super.key});

  @override
  State<WrongLocationScreen> createState() => _WrongLocationScreenState();
}

class _WrongLocationScreenState extends State<WrongLocationScreen> {
  final List<String> carMakes = [
    'Civic',
    'Accord',
    'Camry',
    'Corolla',
    'Mustang',
    'F-150',
  ];

  final List<String> carModels = [
    '2012',
    '2013',
    '2014',
    '2015',
    '2016',
    '2017',
  ];

  final List<String> years = [
    '2010',
    '2011',
    '2012',
    '2013',
    '2014',
    '2015',
    '2016',
    '2017',
    '2018',
    '2019',
    '2020',
    '2021',
    '2022',
    '2023',
  ];

  final List<String> areas = [
    'Downtown',
    'Main Road',
    'City Center',
    'North Zone',
    'South Zone',
    'Industrial Area',
  ];

  // Selected dropdown values
  String selectedMake = "Select Car Make";
  String selectedModel = "Select Car Model";
  String selectedYear = "Select Year";
  String selectedArea = "Select Correct Area";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: MyButton(
              onTap: () {
                DialogHelper.FeedbackSentDialog(context);
              },
              radius: 12,
              buttonText: "Submit Feedback",
              hasgrad: true,
            ),
          ),
          Gap(30),
        ],
      ),
      body: AnimatedListView(
        padding: EdgeInsets.all(24),
        children: [
          Gap(50),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Bounce(
                onTap: () {
                  Get.back();
                },
                child: CommonImageView(
                  imagePath: Assets.imagesBackArrowAppbar,
                  height: 32,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "Wrong Location",
                  size: 24,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
                MyText(
                  text: "Tell us where the battery icon should be.",
                  size: 20,
                  paddingBottom: 32,
                  color: kFontText7,
                  weight: FontWeight.w600,
                ),

                // Car Make
                _buildLabel("Make", isRequired: true),
                MyTextField(
                  hint: "Select Car Make",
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
                // CustomDropDown(
                //   hint: "Select Car Make",
                //   items: carMakes,
                //   selectedValue: selectedMake,
                //   onChanged: (newValue) {
                //     setState(() {
                //       selectedMake = newValue;
                //     });
                //   },
                //   bgColor: kWhite,
                //   marginBottom: 12,
                //   width: double.infinity,
                //   prefixIcon: CommonImageView(
                //     imagePath: Assets.imagesCarTaxiFront,
                //     height: 24,
                //   ),
                // ),

                // Car Model
                _buildLabel("Model", isRequired: true),
                MyTextField(
                  hint: "Select Car Model",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesCar,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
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
                //   bgColor: kWhite,
                //   marginBottom: 12,
                //   width: double.infinity,
                //   prefixIcon: CommonImageView(
                //     imagePath: Assets.imagesCar,
                //     height: 24,
                //   ),
                // ),

                // Year
                _buildLabel("Year", isRequired: true),
                MyTextField(
                  hint: "Select Year",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesCalendar2,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
                ),
                // CustomDropDown(
                //   hint: "Select Year",
                //   items: years,
                //   selectedValue: selectedYear,
                //   onChanged: (newValue) {
                //     setState(() {
                //       selectedYear = newValue;
                //     });
                //   },
                //   bgColor: kWhite,
                //   marginBottom: 12,
                //   width: double.infinity,
                //   prefixIcon: CommonImageView(
                //     imagePath: Assets.imagesCalendar2,
                //     height: 24,
                //   ),
                // ),

                // Correct Area
                _buildLabel("Correct Area", isRequired: true),
                MyTextField(
                  hint: "Select Correct Area",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesBatteryCharging,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
                ),
                // Message Field
                _buildLabel("Message"),
                MyTextField(
                  hint: "Write your message here",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesTarget,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String label, {bool isRequired = false}) {
    return Row(
      children: [
        MyText(
          text: label,
          size: 20,
          paddingBottom: 12,
          color: kFontText,
          weight: FontWeight.w600,
        ),
        if (isRequired)
          MyText(
            text: "*",
            size: 20,
            paddingBottom: 12,
            color: kPrimaryColor,
            weight: FontWeight.w600,
          ),
      ],
    );
  }
}
