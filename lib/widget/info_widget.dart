import 'package:bmi/core/theme/app_colors.dart';
import 'package:bmi/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({
    super.key,
    required this.info,
    required this.text,
    required this.color,
    required this.onPlus,
    required this.onMinus,
    required this.isSwitched,
  });

  final double info;
  final String text;
  final Color color;
  final void Function() onPlus;
  final void Function() onMinus;
  final bool isSwitched;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color,
      ),
      child: Column(
        children: [
          SizedBox(height: 15),
          Text(
            text,
            style: AppTextStyles.cardLabel(
              isSwitched ? AppColors.dark.text2 : AppColors.light.text2,
            ),
          ),
          Text(
            info.round().toString(),
            style: AppTextStyles.value(
              isSwitched ? AppColors.dark.text1 : AppColors.light.text1,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              IconButton(
                onPressed: onMinus,
                icon: Icon(Icons.remove),
                color: isSwitched ? AppColors.dark.icon : AppColors.light.icon,
                iconSize: 40,
                style: IconButton.styleFrom(
                  backgroundColor: isSwitched
                      ? AppColors.dark.buttonText
                      : AppColors.light.buttonText,
                  elevation: 6,
                  shadowColor: Colors.black,
                ),
              ),
              SizedBox(width: 35),

              IconButton(
                onPressed: onPlus,
                icon: Icon(Icons.add),
                color: isSwitched ? AppColors.dark.icon : AppColors.light.icon,
                iconSize: 40,
                style: IconButton.styleFrom(
                  elevation: 6,
                  shadowColor: Colors.black,
                  backgroundColor: isSwitched
                      ? AppColors.dark.buttonText
                      : AppColors.light.buttonText,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
