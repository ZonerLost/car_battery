// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:fire_fighter/views/screens/home/locate_battery.dart';
import 'package:fire_fighter/views/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:fire_fighter/constants/app_colors.dart';
import 'package:fire_fighter/generated/assets.dart';
import 'package:fire_fighter/views/widget/common_image_view_widget.dart';
import 'package:fire_fighter/views/widget/custom_animated_column.dart';
import 'package:get/get.dart';

class RecentSearchesScreen extends StatefulWidget {
  const RecentSearchesScreen({super.key});

  @override
  State<RecentSearchesScreen> createState() => _RecentSearchesScreenState();
}

class _RecentSearchesScreenState extends State<RecentSearchesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedListView(
        padding: EdgeInsets.all(24),
        children: [
          Gap(100),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Recent Searches",
                size: 24,
                color: kFontText,
                weight: FontWeight.w700,
              ),
              MyText(
                text: "Quickly access cars you looked up before.",
                size: 16,
                color: kFontText7,
                weight: FontWeight.w500,
              ),
              Gap(20),
              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.all(0),
                physics: NeverScrollableScrollPhysics(),
                itemCount: 8, // Matches the number of items in the image
                itemBuilder: (context, index) {
                  final searches = [
                    {
                      "model": "Toyota Corolla (2015)",
                      "location": "Battery Located In Engine Bay, Right Side",
                      "image": Assets.imagesCarRecent,
                    },
                    {
                      "model": "Ford F-150 (2020)",
                      "location": "Battery Located Under Rear Seat",
                      "image": Assets.imagesCarRecent2,
                    },
                    {
                      "model": "Chevrolet Silverado (2021)",
                      "location": "Battery Positioned In The Engine Bay",
                      "image": Assets.imagesCarRecent3,
                    },
                    {
                      "model": "Ram 1500 (2022)",
                      "location": "Battery Found Beneath The Driver's Seat",
                      "image": Assets.imagesCarRecent,
                    },
                    {
                      "model": "Toyota Tundra (2022)",
                      "location":
                          "Battery Is Situated In Front Of The Firewall",
                      "image": Assets.imagesCarRecent2,
                    },
                    {
                      "model": "Nissan Titan (2021)",
                      "location": "Battery Placed Under The Hood, Access...",
                      "image": Assets.imagesCarRecent3,
                    },
                    {
                      "model": "Ram 1500 (2021)",
                      "location": "Battery Located Under The Driver's Sid...",
                      "image": Assets.imagesCarRecent,
                    },
                    {
                      "model": "Toyota Tundra (2021)",
                      "location": "Battery Integrated Into The Front Comp...",
                      "image": Assets.imagesCarRecent2,
                    },
                  ];
                  final search = searches[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Bounce(
                      onTap: () {
                        Get.to(() => LocateBatteryScreen());
                      },
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: kWhite,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: kBorderColor),
                        ),
                        child: Row(
                          children: [
                            CommonImageView(
                              imagePath: search["image"]!, // Assert non-null
                              height: 40,
                            ),
                            Gap(12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyText(
                                    text: search["model"]!,
                                    size: 16,
                                    color: kFontText,
                                    weight: FontWeight.w600,
                                  ),
                                  MyText(
                                    text: search["location"]!,
                                    size: 14,
                                    color: kFontText7,
                                    weight: FontWeight.w500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
