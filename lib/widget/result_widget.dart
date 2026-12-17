import 'package:bmi/logic/calculate.dart';
import 'package:flutter/material.dart';

class ResultWidget extends StatelessWidget {
  const ResultWidget({
    super.key,
    required this.height,
    required this.weight,
    required this.age,
    required this.gender,
  });
  final double height;
  final double weight;
  final double age;
  final String gender;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(right: 19.0, left: 19.0),
        child: Container(
          height: 480,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Color(0xff333244),
          ),
          child: Column(
            children: [
              SizedBox(height: 58),
              Text(
                Calculate.getResult(height, weight),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .bold,
                  color: Color(0xff21BF73),
                ),
              ),
              SizedBox(height: 33),

              Text(
                Calculate.calculateBMI(height, weight).toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: .bold,
                  color: Color(0xffFFFFFF),
                ),
              ),
              SizedBox(height: 60),

              Padding(
                padding: const EdgeInsets.only(right: 15.0, left: 15.0),
                child: Text(
                  Calculate.getInterpretation(height, weight),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .w500,
                    color: Color(0xff8B8C9E),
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
