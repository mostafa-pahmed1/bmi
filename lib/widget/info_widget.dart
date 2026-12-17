import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  const InfoWidget({
    super.key,
    required this.info,
    required this.text,
    required this.color,
    required this.onPlus,
    required this.onMinus,
  });

  final double info;
  final String text;
  final Color color;
  final void Function() onPlus;
  final void Function() onMinus;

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
            style: TextStyle(
              color: Color(0xff8B8C9E),
              fontSize: 20,
              fontWeight: FontWeight.w300,
            ),
          ),
          Text(
            info.round().toString(),
            style: TextStyle(
              color: Color(0xffFFFFFF),
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              IconButton(
                onPressed: onMinus,
                icon: Icon(Icons.remove),
                color: Color(0xffFFFFFF),
                iconSize: 40,
                style: IconButton.styleFrom(
                  backgroundColor: Color(0xff8B8C9E),
                  elevation: 6,
                  shadowColor: Colors.black,
                ),
              ),
              SizedBox(width: 35),

              IconButton(
                onPressed: onPlus,
                icon: Icon(Icons.add),
                color: Color(0xffFFFFFF),
                iconSize: 40,
                style: IconButton.styleFrom(
                  elevation: 6,
                  shadowColor: Colors.black,
                  backgroundColor: Color(0xff8B8C9E),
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
