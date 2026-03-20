import 'package:flutter/material.dart';

class OfflineGroupWidget extends StatelessWidget {
  const OfflineGroupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(Icons.work, color: Colors.grey, size: 9),
        ),
        SizedBox(width: 4),
        Text(
          "Offline",
          style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
