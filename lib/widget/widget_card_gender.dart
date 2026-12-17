import 'package:flutter/material.dart';

class CardGender extends StatelessWidget {
  const CardGender({
    super.key,
    required this.isMaleSelected,
    required this.gender,
    required this.icon,
    required this.onTap,
  });

  final bool isMaleSelected;
  final String gender;
  final String icon;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isMaleSelected ? Color(0xff24263B) : Color(0xff333244),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            Image.asset(icon),
            SizedBox(height: 19),
            Text(
              gender,
              style: TextStyle(
                color: Color(0xff8B8C9E),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 7),
          ],
        ),
      ),
    );
  }
}
