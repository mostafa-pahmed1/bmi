import 'package:bmi/core/theme/app_colors.dart';
import 'package:bmi/core/theme/app_text_styles.dart';
import 'package:bmi/logic/calculate.dart';
import 'package:flutter/material.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({
    super.key,
    required this.height,
    required this.weight,
    required this.age,
    required this.gender,
    required this.isSwitched,
  });
  final double height;
  final double weight;
  final double age;
  final String gender;
  final bool isSwitched;
  @override
  Widget build(BuildContext context) {
    String calculate = Calculate.getResult(height, weight);

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 19.0, left: 19.0),
        child: Container(
          height: 480,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isSwitched ? AppColors.dark.card2 : AppColors.light.card2,
          ),
          child: Column(
            children: [
              SizedBox(height: 58),
              Text(
                calculate,
                style: AppTextStyles.resultCategory(
                  calculate == 'Underweight'
                      ? isSwitched
                            ? AppColors.dark.underweight
                            : AppColors.light.underweight
                      : calculate == 'Normal'
                      ? isSwitched
                            ? AppColors.dark.normal
                            : AppColors.light.normal
                      : calculate == 'Overweight'
                      ? isSwitched
                            ? AppColors.dark.overweight
                            : AppColors.light.overweight
                      : isSwitched
                      ? AppColors.dark.obese
                      : AppColors.light.obese,
                ),
              ),
              SizedBox(height: 33),
              Text(
                Calculate.calculateBMI(height, weight).toStringAsFixed(1),
                style: AppTextStyles.resultValue(
                  isSwitched ? AppColors.dark.text1 : AppColors.light.text1,
                ),
              ),
              SizedBox(height: 60),

              Padding(
                padding: const EdgeInsets.only(right: 15.0, left: 15.0),
                child: Text(
                  Calculate.getInterpretation(height, weight),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.resultMessage(
                    isSwitched ? AppColors.dark.text2 : AppColors.light.text2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
