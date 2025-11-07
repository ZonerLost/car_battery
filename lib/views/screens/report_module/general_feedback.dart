// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:fire_fighter/views/screens/dialogs/dialogs.dart';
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

class GeneralFeedbackScreen extends StatefulWidget {
  const GeneralFeedbackScreen({super.key});

  @override
  State<GeneralFeedbackScreen> createState() => _GeneralFeedbackScreenState();
}

class _GeneralFeedbackScreenState extends State<GeneralFeedbackScreen> {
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
  String selectedModel =
      "Select Category i.e Legal chatbot..."; // Initialize with hint text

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
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  text: "General Feedback",
                  size: 24,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
                MyText(
                  text:
                      "Have another issue or suggestion? Share your feedback with our team.",
                  size: 20,
                  paddingBottom: 32,
                  color: kFontText7,
                  weight: FontWeight.w600,
                ),
                MyText(
                  text: "Email",
                  size: 16,
                  paddingBottom: 12,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
                MyTextField(
                  hint: "Enter your email ",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesPerson,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
                ),
                MyText(
                  text: "Category ",
                  size: 20,
                  paddingBottom: 12,
                  color: kFontText,
                  weight: FontWeight.w600,
                ),
                // CustomDropDown(
                //   hint: "Select Category i.e Legal chatbot...",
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
                //     imagePath: Assets.imagesTag,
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
                      imagePath: Assets.imagesTag,
                      height: 24,
                    ),
                  ),
                  borderColor: kBorderColor3,
                ),
                MyText(
                  text: "Message",
                  size: 16,
                  paddingBottom: 12,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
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
                MyText(
                  text: "Add Attachment (Optional)",
                  size: 16,
                  paddingBottom: 12,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
                MyTextField(
                  hint: "Proof.png",
                  hintsize: 14,
                  hintColor: kFontText5,
                  hintWeight: FontWeight.w600,
                  marginBottom: 12,
                  prefix: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesNote,
                      height: 24,
                    ),
                  ),
                  suffix: CommonImageView(
                    imagePath: Assets.imagesUpload,
                    height: 18,
                  ),
                  borderColor: kBorderColor3,
                ),

                Gap(20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
