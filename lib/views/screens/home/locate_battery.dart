// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:fire_fighter/views/screens/dialogs/dialogs.dart';
import 'package:fire_fighter/views/widget/my_button_new.dart';
import 'package:fire_fighter/views/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:fire_fighter/constants/app_colors.dart';
import 'package:fire_fighter/generated/assets.dart';
import 'package:fire_fighter/views/widget/common_image_view_widget.dart';
import 'package:fire_fighter/views/widget/custom_animated_column.dart';
import 'package:get/get.dart';

class LocateBatteryScreen extends StatefulWidget {
  const LocateBatteryScreen({super.key});

  @override
  State<LocateBatteryScreen> createState() => _LocateBatteryScreenState();
}

class _LocateBatteryScreenState extends State<LocateBatteryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          Gap(16),
          ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.all(0),
            physics: NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder:
                (context, index) => Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          MyText(
                            text: "Toyota Corolla (2015–2017)",
                            size: 24,
                            color: kFontText,
                            weight: FontWeight.w700,
                          ),
                        ],
                      ),
                      MyText(
                        text:
                            "Battery location identified below. Follow the blinking marker.",
                        size: 16,
                        color: kFontText7,
                        weight: FontWeight.w600,
                      ),
                      Gap(40),
                      CommonImageView(imagePath: Assets.imagesCarSs),
                      Gap(44),
                      MyButton(
                        onTap: () {
                          DialogHelper.FeedbackSentDialog(context);
                        },
                        backgroundColor: kSecondaryGreenColor.withOpacity(0.2),
                        radius: 12,
                        hasicon: true,
                        choiceIcon: Assets.imagesThumbsUp,
                        buttonText: "Correct",
                        fontColor: kSecondaryGreenColor,
                        hasgrad: true,
                      ),
                      Gap(12),
                      MyButton(
                        onTap: () {
                          DialogHelper.FeedbackSentDialog(context);
                        },
                        backgroundColor: kPrimaryColor.withOpacity(0.2),
                        radius: 12,
                        hasicon: true,
                        choiceIcon: Assets.imagesThumbsDown,
                        buttonText: "Issue Report",
                        fontColor: kPrimaryColor,
                        hasgrad: true,
                      ),
                      Gap(40),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
