import 'package:bmi/core/constant/const.dart';
import 'package:bmi/core/theme/app_colors.dart';
import 'package:bmi/core/theme/app_text_styles.dart';
import 'package:bmi/widget/appBar_widget.dart';
import 'package:bmi/widget/info_widget.dart';
import 'package:bmi/widget/widget_card_gender.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSwitched = true;
  double height = 150.0;
  double weight = 70.0;
  double age = 26.0;
  bool isMaleSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isSwitched
          ? AppColors.dark.scaffoldBackground
          : AppColors.light.scaffoldBackground,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 19.0),
          child: Column(
            children: [
              AppBarWidget(
                switched: true,
                isSwitched: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: CardGender(
                      isSwitched: isSwitched,
                      isMaleSelected: isMaleSelected,
                      gender: Constants.male,
                      icon: Constants.maleIcon,
                      onTap: () {
                        setState(() {
                          isMaleSelected = true;
                        });
                      },
                    ),
                  ),

                  SizedBox(width: 9),

                  Expanded(
                    child: CardGender(
                      isSwitched: isSwitched,
                      isMaleSelected: !isMaleSelected,
                      gender: Constants.female,
                      icon: Constants.femaleIcon,
                      onTap: () {
                        setState(() {
                          isMaleSelected = false;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: isSwitched
                      ? AppColors.dark.card2
                      : AppColors.light.card2,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 24),
                    Text(
                      Constants.height,
                      style: AppTextStyles.cardLabel(
                        isSwitched
                            ? AppColors.dark.text2
                            : AppColors.light.text2,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        text: height.round().toString(),
                        style: AppTextStyles.value(
                          isSwitched
                              ? AppColors.dark.text1
                              : AppColors.light.text1,
                        ),
                        children: [
                          TextSpan(
                            text: " ${Constants.cm}",
                            style: AppTextStyles.valueUnit(
                              isSwitched
                                  ? AppColors.dark.text1
                                  : AppColors.light.text1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      activeColor: isSwitched
                          ? AppColors.dark.sliderTrack
                          : AppColors.light.sliderTrack,
                      value: height,
                      min: 35,
                      max: 200,
                      onChanged: (value) {
                        setState(() {
                          height = value;
                        });
                      },
                    ),
                    SizedBox(height: 26),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: InfoWidget(
                      isSwitched: isSwitched,
                      info: weight,
                      text: Constants.weight,
                      color: isSwitched
                          ? AppColors.dark.card1
                          : AppColors.light.card1,
                      onPlus: () {
                        setState(() {
                          weight++;
                        });
                      },
                      onMinus: () {
                        if (weight > 0) {
                          setState(() {
                            weight--;
                          });
                        }
                      },
                    ),
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: InfoWidget(
                      isSwitched: isSwitched,
                      info: age,
                      text: Constants.age,
                      color: isSwitched
                          ? AppColors.dark.card2
                          : AppColors.light.card2,
                      onPlus: () {
                        setState(() {
                          age++;
                        });
                      },
                      onMinus: () {
                        if (age > 0) {
                          setState(() {
                            age--;
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: MaterialButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              Constants.result,
              arguments: {
                Constants.gender: isMaleSelected
                    ? Constants.male
                    : Constants.female,
                Constants.height: height,
                Constants.weight: weight,
                Constants.age: age,
                Constants.isSwitched: isSwitched,
              },
            );
          },
          color: Color(0xff3D81E8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.0),
            child: Text(
              Constants.calculate,
              style: AppTextStyles.buttonLabel(Color(0xffFFFFFF)),
            ),
          ),
        ),
      ),
    );
  }
}
