import 'package:flutter/material.dart';

class OnlineTeamWidget extends StatelessWidget {
  const OnlineTeamWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(Icons.work, color: Colors.green, size: 9),
        ),
        SizedBox(width: 4),
        Text(
          "Working",
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
