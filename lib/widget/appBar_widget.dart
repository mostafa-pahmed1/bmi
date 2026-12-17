import 'package:bmi/core/constant/const.dart';
import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.isSwitched,
    required this.onChanged,
    required this.switched,
  });

  final bool isSwitched;
  final bool switched;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: Color(0xff24263B),
      ),
      child: Row(
        children: [
          switched
              ? Switch(
                  value: isSwitched,
                  activeThumbColor: Color(0xffFFFFFF),
                  activeTrackColor: Color(0xff3D81E8),
                  inactiveThumbColor: Color(0xffFFFFFF),
                  inactiveTrackColor: Color(0xff3D81E8),
                  onChanged: onChanged,
                )
              : SizedBox.shrink(),

          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 13.0),
                child: Text(
                  Constants.appName,
                  style: TextStyle(
                    color: Color(0xffFFFFFF),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
