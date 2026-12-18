import 'package:bmi/core/theme/app_colors.dart';
import 'package:bmi/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CardGender extends StatelessWidget {
  const CardGender({
    super.key,
    required this.isMaleSelected,
    required this.gender,
    required this.icon,
    required this.onTap,
    required this.isSwitched,
  });

  final bool isMaleSelected;
  final String gender;
  final String icon;
  final Function() onTap;
  final bool isSwitched;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 2,
            color: isSwitched
                ? isMaleSelected
                      ? AppColors.dark.border
                      : AppColors.dark.card2
                : isMaleSelected
                ? AppColors.light.border
                : AppColors.light.card2,
          ),
          borderRadius: BorderRadius.circular(12),
          color: isSwitched
              ? isMaleSelected
                    ? AppColors.dark.selectedCard
                    : AppColors.dark.card2
              : isMaleSelected
              ? AppColors.light.selectedCard
              : AppColors.light.card2,
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            Image.asset(
              icon,
              color: isSwitched
                  ? isMaleSelected
                        ? AppColors.dark.iconSelected
                        : AppColors.dark.iconUnSelected
                  : isMaleSelected
                  ? AppColors.light.iconSelected
                  : AppColors.light.iconUnSelected,
            ),
            SizedBox(height: 19),
            Text(
              gender,
              style: AppTextStyles.optionLabel(
                isSwitched ? AppColors.dark.text2 : AppColors.light.text2,
              ),
            ),
            SizedBox(height: 7),
          ],
        ),
      ),
    );
  }
}
