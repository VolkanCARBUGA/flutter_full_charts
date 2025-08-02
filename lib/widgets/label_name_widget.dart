import 'package:flutter/material.dart';

class LableNameWidget extends StatelessWidget {
  const LableNameWidget({
    super.key,
    required this.screenSize,
    required this.lableName,
    required this.color,
  });

  final Size screenSize;
  final String lableName;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       Container(
        width: screenSize.width * 0.1,
        height: screenSize.height * 0.02,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(5),
        ),
       ),
       SizedBox(width: screenSize.width * 0.02),
       Text(lableName,style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,color: Colors.black),),
      ],
    );
  }
}