import 'package:bmi/core/constant/const.dart';
import 'package:bmi/core/theme/app_colors.dart';
import 'package:bmi/core/theme/app_text_styles.dart';
import 'package:bmi/widget/appBar_widget.dart';
import 'package:bmi/widget/result_widget.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final double height = args[Constants.height];
    final double weight = args[Constants.weight];
    final double age = args[Constants.age];
    final String gender = args[Constants.gender];
    final bool isSwitched = args[Constants.isSwitched] ?? false;

    return Scaffold(
      backgroundColor: isSwitched
          ? AppColors.dark.scaffoldBackground
          : AppColors.light.scaffoldBackground,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBarWidget(
              isSwitched: isSwitched,
              onChanged: (value) {},
              switched: false,
            ),

            Padding(
              padding: const EdgeInsets.only(left: 21.0, bottom: 25, top: 20.0),
              child: Text(
                Constants.yourResult,
                style: AppTextStyles.resultHeading(
                  isSwitched ? AppColors.dark.text1 : AppColors.light.text1,
                ),
              ),
            ),
            ResultWidget(
              height: height,
              weight: weight,
              age: age,
              gender: gender,
              isSwitched: isSwitched,
            ),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: MaterialButton(
          onPressed: () {
            Navigator.pop(context);
          },
          color: Color(0xff3D81E8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30.0),
            child: Text(
              'Re - Calculate',
              style: AppTextStyles.buttonLabel(Color(0xffFFFFFF)),
            ),
          ),
        ),
      ),
    );
  }
}
